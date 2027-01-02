"""Check everything under modules/, then write what's made from it: the readable pages in read/, the
films' transcripts, and each module's roadmap.json, which AruFlow, the Hub and the main website use.

    python tools/build.py           write them
    python tools/build.py --check   only check, and fail if the written pages are out of date
    python tools/build.py --flow ../Karcytics-flow-cytometry   also put the roadmap in AruFlow

Needs PyYAML.
"""

from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

import verify
import yaml

ROOT = Path(__file__).resolve().parents[1]
TYPES = {"read", "question", "prediction", "do", "app"}
REQUIRED = {"id", "code", "title", "description", "minutes", "license", "authors", "datasets", "steps"}
LINKS = ("next", "on_accept", "on_decline", "on_fail")
OPEN_LICENSES = {"CC-BY-4.0"}


def load(path: Path) -> object:
    return yaml.safe_load(path.read_text())


def check_course(path: Path, datasets: set[str]) -> list[str]:
    c, out = load(path), []
    where = path.parent.name
    out += [f"{where}: missing {k}" for k in sorted(REQUIRED - set(c))]
    if c.get("license") not in OPEN_LICENSES:
        out.append(f"{where}: licence {c.get('license')} isn't one we publish courses under")
    out += [f"{where}: no dataset page called {d}" for d in c.get("datasets", []) if d not in datasets]
    ids = [s["id"] for s in c["steps"]]
    out += [f"{where}: step id {i} is used twice" for i in sorted({i for i in ids if ids.count(i) > 1})]
    for s in c["steps"]:
        at = f"{where}/{s['id']}"
        if s["type"] not in TYPES:
            out.append(f"{at}: unknown type {s['type']}")
        shown = s.get("web_text", s["text"])
        words = [shown, s.get("explanation", "")] + [x.get(k, "") for x in s.get("choices", []) for k in ("text", "feedback")]
        if s.get("web") is not False and any("{…}" in w for w in words):
            out.append(f"{at}: a blank would show on the web")
        if s["type"] in ("question", "prediction") and not s.get("open"):
            right = sum(bool(x.get("correct")) for x in s.get("choices", []))
            if len(s.get("choices", [])) < 2:
                out.append(f"{at}: a question needs at least two choices")
            if s["type"] == "question" and right != 1:
                out.append(f"{at}: {right} choices are marked correct")
        for answer in re.findall(r"\{answer:([^}]+)\}", shown):
            if answer not in {q.get("question_id") for q in c["steps"]}:
                out.append(f"{at}: {{answer:{answer}}} names no question")
    for image in (path.parent / "images").glob("*.svg"):
        if "<title>" not in image.read_text():
            out.append(f"{where}/{image.name}: needs a description (<title>)")
    return out


def check_roadmap(module: Path) -> list[str]:
    out, folders = [], {p.parent.name for p in module.glob("courses/*/course.yaml")}
    stations = [n for s in load(module / "roadmap.yaml")["stages"] for n in s["stations"]]
    codes = {n["code"] for n in stations}
    out += [
        f"roadmap: {n['code']} names a missing course folder"
        for n in stations
        if n["status"] == "open" and n["course"] not in folders
    ]
    out += [
        f"roadmap: {n['code']} needs {r}, which isn't on it" for n in stations for r in n.get("requires", []) if r not in codes
    ]
    return out


def checksums(manifest: dict) -> list[str]:
    files = [f for d in manifest["datasets"] for f in d["files"]]
    return [
        f"manifest: {f.get('name') or f.get('url')} has no SHA-256"
        for f in files
        if not re.fullmatch(r"[0-9a-f]{64}", f.get("sha256", ""))
    ]


def transcript(vtt: str, title: str) -> str:
    """The captions as paragraphs, a new one wherever the speaker pauses."""
    cues = re.findall(r"([\d:.]+) --> ([\d:.]+)[^\n]*\n((?:.+\n?)+)", vtt)
    out, line, last = [], "", 0.0
    for a, b, words in cues:
        start, end = _seconds(a), _seconds(b)
        if line and (start - last > 0.9 or len(line) > 520) and line.rstrip().endswith((".", "?", "!")):
            out.append(line.strip())
            line = ""
        line += " " + " ".join(words.split())
        last = end
    return f"# {title}\n\nTranscript, made from the captions.\n\n" + "\n\n".join([*out, line.strip()]) + "\n"


def _seconds(time: str) -> float:
    return sum(float(x) * 60**i for i, x in enumerate(reversed(time.split(":"))))


def page(c: dict, module: str, folder: str, checked: str) -> str:
    out = [f"# {c['code']} · {c['title']}", "", c["description"], ""]
    out += [f"About {c['minutes']} minutes. Licence: CC BY 4.0, Karcytics.", "", checked, ""]
    if (ROOT / "modules" / module / "courses" / folder / "images/figure.svg").exists():
        out += [
            "<details><summary>The result, in one picture (gives away the answer)</summary>",
            "",
            f"![Figure](../../modules/{module}/courses/{folder}/images/figure.svg)",
            "",
            "</details>",
            "",
        ]
    if c.get("theory"):
        out += ["## What it teaches", "", *[f"- {t}" for t in c["theory"]], ""]
    out += ["## Data", "", *[f"- [{d}](../../datasets/{d}.md)" for d in c["datasets"]], "", "## The lesson", ""]
    for s in c["steps"]:
        if s.get("web") is False:
            continue
        text = re.sub(r"\{answer:[^}]+\}", "(your answer)", s.get("web_text", s["text"])).strip()
        text = text.replace(" (highlighted)", "")
        chapter = re.match(r"Chapter (\d+) of \d+ · ([^\n]+)", text)
        if chapter:
            out += [f"### {chapter[1]}. {chapter[2].strip()}", ""]
            text = text[chapter.end() :].strip()
        text = re.sub(r"(?<!\n)\n(?=[^\n-])", "  \n", text)
        if s["type"] == "do":
            out += ["**In AruFlow.** " + text, ""]
        elif s["type"] in ("question", "prediction"):
            out += [f"**{'Predict' if s['type'] == 'prediction' else 'Question'}.** {text}", ""]
            if s.get("open"):
                continue
            out += [f"- {x['text']}" for x in s["choices"]] + ["", "<details><summary>Answer</summary>", ""]
            out += [f"**{x['text']}**\n" for x in s["choices"] if x.get("correct")]
            out += [s.get("explanation", ""), "", "</details>", ""]
        else:
            out += [text, ""]
    return re.sub(r"\n{3,}", "\n\n", "\n".join(out)).strip() + "\n"


DETAILS = {"goal", "theory", "skills", "story", "question", "data", "note"}


def details(entry: dict) -> list[dict]:
    """`theory: [...]` and `story: "..."` as the app's list of titled notes."""

    def one(kind: str, value: object) -> dict:
        if isinstance(value, dict):
            return {"kind": kind, **value}
        return {"kind": kind, "items" if isinstance(value, list) else "text": value}

    return [one(k, v) for k, v in entry.items() if k in DETAILS]


def app_roadmap(module: Path) -> dict:
    """The roadmap in the format the SDK reads (karcytics_sdk/academy/roadmaps.py)."""
    roadmap, films = load(module / "roadmap.yaml"), load(module / "videos/videos.yaml")
    ids = {s["code"]: s["id"] for stage in roadmap["stages"] for s in stage["stations"]}
    stage_of = {s["code"]: stage["id"] for stage in roadmap["stages"] for s in stage["stations"]}

    def icon(name: str) -> str:
        path = module / "icons" / f"{name}.svg"
        return path.read_text().strip() if path.exists() else ""

    def rule(part: str | dict) -> str | dict:
        return ids[part] if isinstance(part, str) else {"count": part.get("count"), "items": [rule(p) for p in part["items"]]}

    def node(s: dict, stage: dict) -> dict:
        course = load(module / "courses" / s["course"] / "course.yaml") if "course" in s else {}
        both = course | s
        # Needing a course from a stage that must be finished first goes without saying.
        needs = [r for r in both["requires"] if stage_of[r] not in stage["requires"]]
        out = {
            **{k: both[k] for k in ("id", "title", "description", "kind")},
            "status": "planned" if s["status"] == "planned" else "ready",
            "minutes": both["minutes"],
            "requires": [ids[r] for r in needs],
            "badge": both["badge"],
            "badge_icon": "",
            "module": "",
            "code": s["code"],
            "short": s["short"],
            "icon": icon(s["code"].lower()),
            "details": details(both),
        }
        first = [f for f in films if f["before"] == s["code"]]
        if first:
            out["videos"] = [
                {"id": f["app"]["id"], "title": f["title"], "minutes": f["minutes"], "scene": f["app"]["scene"]} for f in first
            ]
        return out

    stages = [
        {
            **{k: stage[k] for k in ("id", "title", "kind", "description")},
            "nodes": [node(s, stage) for s in stage["stations"]],
            "requires": stage["requires"],
            "complete_when": rule(stage["complete_when"]) if "complete_when" in stage else None,
            "badge": stage.get("badge", ""),
            "badge_icon": "",
            "icon": icon(stage["id"]),
            "art": icon(f"{stage['id']}-art"),
            "details": details(stage),
        }
        for stage in roadmap["stages"]
    ]
    cases = [
        {"id": c["id"], "title": c["title"], "nodes": [ids[x] for x in c["courses"]], "description": c["description"]}
        for c in roadmap["cases"]
    ]
    whole = {
        "id": roadmap["id"],
        "title": roadmap["title"],
        "module": module.name,
        "description": roadmap["description"],
        "stages": stages,
        "badge": roadmap["badge"],
        "badge_icon": "",
        "icon": icon("roadmap"),
        "details": details(roadmap),
        "cases": cases,
    }
    return {"format": 1, "module": module.name, "roadmaps": [whole]}


def outputs() -> dict[Path, str]:
    out: dict[Path, str] = {}
    for module in sorted((ROOT / "modules").iterdir()):
        out[module / "roadmap.json"] = json.dumps(app_roadmap(module), indent=2, ensure_ascii=False) + "\n"
        for v in load(module / "videos/videos.yaml") if (module / "videos/videos.yaml").exists() else []:
            folder = module / "videos" / v["id"]
            out[folder / "transcript.md"] = transcript((folder / "captions.vtt").read_text(), v["title"])
        records, good, people = verify.records(module), verify.current(module), verify.people()
        for path in sorted(module.glob("courses/*/course.yaml")):
            code = load(path)["code"]
            checked = "Written with AI. Not verified yet."
            if code in good:
                checked = f"Written with AI. **Verified** by {people[good[code]['by']]['name']} on {good[code]['date']}."
            elif code in records:
                checked = "Written with AI. Changed since it was verified, so it needs checking again."
            out[ROOT / "read" / module.name / f"{path.parent.name}.md"] = page(load(path), module.name, path.parent.name, checked)
    return out


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--flow", type=Path)
    args = parser.parse_args()
    datasets = {p.stem for p in (ROOT / "datasets").glob("*.md")}
    problems = checksums(json.loads((ROOT / "manifest.json").read_text()))
    for module in sorted((ROOT / "modules").iterdir()):
        problems += check_roadmap(module) + verify.problems(module)
        for path in sorted(module.glob("courses/*/course.yaml")):
            problems += check_course(path, datasets)
    for path, words in outputs().items():
        if args.check:
            if not path.exists() or path.read_text() != words:
                problems.append(f"{path.relative_to(ROOT)} is out of date: run python tools/build.py")
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(words)
    if args.flow and not problems:
        target = args.flow / "src/karcytics_plugins/flow_cytometry/academy/roadmaps.json"
        target.write_text((ROOT / "modules/flow_cytometry/roadmap.json").read_text())
    print("\n".join(problems) or "All good.", file=sys.stderr if problems else sys.stdout)
    return 1 if problems else 0


if __name__ == "__main__":
    raise SystemExit(main())
