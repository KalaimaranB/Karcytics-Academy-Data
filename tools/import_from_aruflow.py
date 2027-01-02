"""Write modules/<module>/ from AruFlow's Academy courses, and check that no wording changed.

Until the AruFlow release that reads this repository, the courses are still edited in AruFlow.
Running this brings their newest text here:

    python tools/import_from_aruflow.py --flow ../Karcytics-flow-cytometry --sdk ../Karcytics-SDK

Needs PyYAML. Nothing in AruFlow is imported or run: the SDK's exporter reads the source as text.
"""

from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
import tempfile
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parents[1]
MODULE = "flow_cytometry"
OUT = ROOT / "modules" / MODULE

# AruFlow's course variables, by the code the roadmap shows, and each course's folder here.
COURSES = {
    "A6": ("course_functional_assays", "a6-functional-assays", ["ire1-cell-cycle"]),
    "C1": ("course_reporter_basics", "c1-reading-a-reporter", ["flopr-promoters"]),
    "C2": ("course_derived_parameters", "c2-derived-parameters", ["flopr-promoters"]),
    "C3": ("course_induction_series", "c3-induction-series", ["iptg-induction"]),
    "B1": ("course_spectral_basics", "b1-more-detectors-than-dyes", ["tongue-tumour"]),
    "B3": ("course_honest_negatives", "b3-honest-negatives", ["tongue-tumour"]),
}
# Their files are being replaced, and the text may change with them.
WAITING_FOR_DATA = {"F1", "F2", "F3", "A1", "A2", "A3", "A4"}

TYPES = {
    "InfoStep": "read",
    "QuestionStep": "question",
    "InteractionStep": "do",
    "VerificationStep": "do",
    "ForcedInteractionStep": "do",
    "ConsentStep": "app",
    "ActionStep": "app",
}
# How a step that only reports what the app is doing begins.
APP_STATUS = ("Checking ", "Getting your ", "Reading ", "Looking for ", "Comparing your two ", "Fitting your ", "Locating ")
LINKS = {
    "next_step_id": "next",
    "on_success_step_id": "next",
    "on_accept_step_id": "on_accept",
    "on_decline_step_id": "on_decline",
    "on_fail_step_id": "on_fail",
}


def to_markdown(text: str) -> str:
    """AruFlow's markup as Markdown: <br> is a line break, and • starts a bullet."""
    return re.sub(r"(?m)^• ", "- ", text.replace("<br>", "\n"))


def to_aruflow(text: str) -> str:
    """The way back. The importer uses it to prove that to_markdown lost nothing."""
    return re.sub(r"(?m)^- ", "• ", text).replace("\n", "<br>")


class Dumper(yaml.SafeDumper):
    def increase_indent(self, flow=False, indentless=False):
        return super().increase_indent(flow, False)


def _string(dumper: yaml.SafeDumper, value: str) -> yaml.ScalarNode:
    block = "\n" in value or len(value) > 88
    return dumper.represent_scalar("tag:yaml.org,2002:str", value, style="|" if block else None)


Dumper.add_representer(str, _string)


def dump(data: object, head: str) -> str:
    body = yaml.dump(data, Dumper=Dumper, sort_keys=False, allow_unicode=True, width=10**6)
    return head + re.sub(r"(?m)^( *)- id:", r"\n\1- id:", body)


def export(flow: Path, sdk: Path) -> dict:
    with tempfile.TemporaryDirectory() as tmp:
        out = Path(tmp) / "academy.json"
        script = sdk / "src/karcytics_sdk/academy/export.py"
        subprocess.run([sys.executable, script, flow, "--module", MODULE, "--out", out], check=True, stdout=subprocess.DEVNULL)
        return json.loads(out.read_text())


def app_only(raw: dict, only_on_fail: set[str], web: dict) -> bool:
    """Steps about the app itself: downloads, workspace checks, and what it says when a check fails."""
    return (
        raw["type"] in ("ConsentStep", "ActionStep")
        or raw["id"] in only_on_fail
        or raw["id"] in web["hide"]
        or (TYPES[raw["type"]] == "do" and raw["text"].startswith(APP_STATUS))
    )


def step(raw: dict, only_on_fail: set[str], web: dict) -> dict:
    out: dict = {"id": raw["id"], "type": "prediction" if raw.get("kind") == "predict" else TYPES[raw["type"]]}
    if app_only(raw, only_on_fail, web):
        out["web"] = False
    out["text"] = to_markdown(raw["text"])
    if raw["id"] in web["fill"]:
        text = out["text"]
        for value in web["fill"][raw["id"]]:
            text = text.replace("{…}", value, 1)
        out["web_text"] = text
    elif raw["id"] in web["text"]:
        out["web_text"] = web["text"][raw["id"]].strip()
    if raw.get("choices"):
        out["choices"] = [
            {k: to_markdown(v) if isinstance(v, str) else v for k, v in choice.items()} for choice in raw["choices"]
        ]
    elif raw["type"] == "QuestionStep":
        out["open"] = True  # AruFlow builds the choices from the learner's own numbers
    for source, name in (("explanation", "explanation"), ("failure_hint", "hint"), ("stuck_hint_text", "stuck_hint")):
        if raw.get(source):
            out[name] = to_markdown(raw[source])
    for source, name in (("accept_text", "accept"), ("decline_text", "decline")):
        if raw.get(source):
            out[name] = raw[source]
    if raw.get("variants"):
        out["wordings"] = [to_markdown(v["text"]) for v in raw["variants"]]
    if raw.get("question_id"):
        out["question_id"] = raw["question_id"]
    for source, name in LINKS.items():
        if raw.get("links", {}).get(source):
            out[name] = raw["links"][source]
    return out


def same_words(raw: dict, written: dict) -> bool:
    pairs = [(raw["text"], written["text"]), (raw.get("explanation", ""), written.get("explanation", ""))]
    pairs += [(raw.get("failure_hint", ""), written.get("hint", ""))]
    pairs += [
        (a.get(k, ""), b.get(k, ""))
        for a, b in zip(raw.get("choices", []), written.get("choices", []), strict=True)
        for k in ("text", "feedback")
    ]
    return all(a == to_aruflow(b) for a, b in pairs)


def details(node: dict) -> dict:
    return {d["kind"]: d.get("text") or d.get("items") for d in node.get("details", [])}


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--flow", type=Path, required=True)
    parser.add_argument("--sdk", type=Path, required=True)
    args = parser.parse_args()
    data = export(args.flow, args.sdk)
    web = yaml.safe_load((ROOT / "tools/web_text.yaml").read_text())
    by_var = {c["id"]: c for c in data["courses"]}
    (roadmap,) = [r for r in data["roadmaps"] if r["id"] == "flow.expert"]
    nodes = {n["code"]: n for s in roadmap["stages"] for n in s["nodes"]}
    code_of = {n["id"]: n["code"] for n in nodes.values()}
    note = "# Imported from AruFlow by tools/import_from_aruflow.py. Until AruFlow reads this file, edits here are suggestions.\n"

    used: set[str] = set()
    missing: list[str] = []
    for code, (var, folder, datasets) in COURSES.items():
        course, node = by_var[var], nodes[code]
        good: set[str] = set()
        fail: set[str] = set()
        for s in course["steps"]:
            for k, v in s.get("links", {}).items():
                (fail if "fail" in k else good).add(v)
        steps = [step(s, fail - good, web) for s in course["steps"]]
        written = {
            "id": node["id"],
            "code": code,
            "title": course["title"],
            "description": course["description"],
            "minutes": course["estimated_minutes"],
            "requires": [code_of[r] for r in node["requires"]] or (["F3"] if code in ("A6", "B1", "C1") else []),
            "badge": course["badge_reward"],
            "license": "CC-BY-4.0",
            "authors": ["Karcytics"],
            "datasets": datasets,
            **details(node),
            "steps": steps,
        }
        path = OUT / "courses" / folder / "course.yaml"
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(dump(written, note))
        back = yaml.safe_load(path.read_text())
        changed = [a["id"] for a, b in zip(course["steps"], back["steps"], strict=True) if not same_words(a, b)]
        if changed:
            print(f"{code}: wording changed on the way in: {changed}", file=sys.stderr)
            return 1
        blank = [s["id"] for s in back["steps"] if s.get("web") is not False and "{…}" in s.get("web_text", s["text"])]
        if blank:
            print(f"{code}: these need an entry in tools/web_text.yaml: {blank}", file=sys.stderr)
            missing += blank
        used |= {s["id"] for s in back["steps"]}
        shown = sum(s.get("web") is not False for s in back["steps"])
        print(f"{code}  {len(steps)} steps, {shown} shown on the web, wording identical")
    stale = (set(web["fill"]) | set(web["text"]) | set(web["hide"])) - used
    if stale:
        print(f"tools/web_text.yaml names steps that no longer exist: {sorted(stale)}", file=sys.stderr)
        return 1

    def entry(n: dict) -> dict:
        ready = n["code"] in COURSES
        out = {"code": n["code"], "id": n["id"], "title": n["title"], "short": n.get("short", n["title"]), "kind": n["kind"]}
        out["status"] = "open" if ready else "new-data" if n["code"] in WAITING_FOR_DATA else "planned"
        if ready:
            return out | {"course": COURSES[n["code"]][1]}
        out |= {"description": n["description"], "minutes": n.get("minutes", 0), "requires": [code_of[r] for r in n["requires"]]}
        return out | details(n)

    stages = [
        {
            "id": s["id"],
            "title": s["title"],
            "kind": s["kind"],
            "description": s["description"],
            "stations": [entry(n) for n in s["nodes"]],
        }
        for s in roadmap["stages"]
    ]
    out = {"id": roadmap["id"], "title": roadmap["title"], "description": roadmap["description"], "stages": stages}
    (OUT / "roadmap.yaml").write_text(dump(out, note))
    return 1 if missing else 0


if __name__ == "__main__":
    raise SystemExit(main())
