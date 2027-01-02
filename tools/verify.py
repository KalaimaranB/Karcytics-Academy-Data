"""Mark a course as checked by a person, or take the mark away.

    python tools/verify.py                          show every course's status
    python tools/verify.py C1 --by kalaimaran       verify C1, after confirming what was checked
    python tools/verify.py C1 --remove              take the mark away
    python tools/verify.py F1 --by kalaimaran --in ../Karcytics-Education-Site/waiting

A record names a person from people.yaml, a date, and a fingerprint of what they checked: the lesson, its
images and its data files. If any of those change, the fingerprint no longer fits and the course stops
counting as verified until someone checks it again. Nothing else removes a mark but `--remove`.

Needs PyYAML.
"""

from __future__ import annotations

import argparse
import datetime
import hashlib
import json
import re
import sys
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parents[1]
CHECKLIST = (
    "I worked through the whole course in the software.",
    "The science is right, and so is every question, answer and explanation.",
    "The numbers and results match what the data gives.",
    "The data's source and licence are right.",
)
HEAD = "# Who checked each course, and what they checked. Written by tools/verify.py: don't edit it by hand.\n"


def fingerprint(course: Path, files: dict[str, list[dict]]) -> str:
    """Of a course folder and its data. The website works this out the same way (src/lib/verified.ts)."""
    names = ["course.yaml", *(f"images/{p.name}" for p in (course / "images").glob("*") if not p.name.startswith("."))]
    lines = [f"{n} {hashlib.sha256((course / n).read_bytes()).hexdigest()}" for n in names]
    for dataset in yaml.safe_load((course / "course.yaml").read_text())["datasets"]:
        lines += [f"data/{dataset}/{f['name']} {f['sha256']}" for f in files[dataset]]
    return hashlib.sha256("\n".join(sorted(lines, key=str.encode)).encode()).hexdigest()


def data_files() -> dict[str, list[dict]]:
    manifest = json.loads((ROOT / "manifest.json").read_text())
    return {Path(d["page"]).stem: d["files"] for d in manifest["datasets"]}


def people() -> dict[str, dict]:
    return {p["id"]: p for p in yaml.safe_load((ROOT / "people.yaml").read_text())}


def courses(module: Path) -> dict[str, Path]:
    return {yaml.safe_load(p.read_text())["code"]: p.parent for p in sorted(module.glob("courses/*/course.yaml"))}


def records(module: Path) -> dict[str, dict]:
    path = module / "verified.yaml"
    return (yaml.safe_load(path.read_text()) or {}) if path.exists() else {}


def current(module: Path) -> dict[str, dict]:
    """The records that still fit their course."""
    files, found = data_files(), courses(module)
    return {c: r for c, r in records(module).items() if c in found and r["fingerprint"] == fingerprint(found[c], files)}


def problems(module: Path) -> list[str]:
    out, known, found = [], people(), courses(module)
    for code, r in records(module).items():
        at = f"{module.name}/verified.yaml: {code}"
        if code not in found:
            out.append(f"{at} isn't a course here")
        if not known.get(r.get("by"), {}).get("verifies"):
            out.append(f"{at} was verified by {r.get('by')}, who isn't allowed to in people.yaml")
        if not isinstance(r.get("date"), datetime.date) or not re.fullmatch(r"[0-9a-f]{64}", str(r.get("fingerprint"))):
            out.append(f"{at} needs a date and a fingerprint")
    return out


def write(module: Path, entries: dict[str, dict]) -> None:
    body = yaml.safe_dump({k: entries[k] for k in sorted(entries)}, sort_keys=False, allow_unicode=True) if entries else ""
    (module / "verified.yaml").write_text(HEAD + body)


def show(modules: list[Path]) -> None:
    for module in modules:
        kept, good = records(module), current(module)
        for code in courses(module):
            r = kept.get(code)
            state = (
                "not verified"
                if not r
                else f"verified by {r['by']}, {r['date']}"
                if code in good
                else "changed since it was verified"
            )
            print(f"{module.name:16} {code:4} {state}")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("code", nargs="?")
    parser.add_argument("--by")
    parser.add_argument("--remove", action="store_true")
    parser.add_argument("--in", dest="where", type=Path, default=ROOT / "modules", help="the folder that holds the modules")
    parser.add_argument("--module", default="flow_cytometry")
    args = parser.parse_args()
    if not args.code:
        show([p for p in sorted(args.where.iterdir()) if p.is_dir()])
        return 0
    module = args.where / args.module
    entries, code = records(module), args.code.upper()
    folder = courses(module).get(code)
    if not folder:
        return _stop(f"No course {code} in {module}.")
    if args.remove:
        if entries.pop(code, None) is None:
            return _stop(f"{code} isn't verified.")
        write(module, entries)
        print(f"{code} is no longer verified. Run python tools/build.py, then commit.")
        return 0
    person = people().get(args.by or "")
    if not person or not person.get("verifies"):
        allowed = ", ".join(i for i, p in people().items() if p.get("verifies"))
        return _stop(f"Say who checked it with --by. Allowed in people.yaml: {allowed}.")
    print(f"{person['name']}, for {code}:\n" + "\n".join(f"  - {line}" for line in CHECKLIST))
    if input("Is all of this true? Type yes: ").strip().lower() != "yes":
        return _stop("Nothing changed.")
    entries[code] = {
        "by": args.by,
        "date": datetime.datetime.now().astimezone().date(),
        "fingerprint": fingerprint(folder, data_files()),
    }
    write(module, entries)
    print(f"{code} is verified. Run python tools/build.py, then commit.")
    return 0


def _stop(why: str) -> int:
    print(why, file=sys.stderr)
    return 1


if __name__ == "__main__":
    raise SystemExit(main())
