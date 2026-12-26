#!/usr/bin/env python3
"""aid-backlog-check.py — the shape of a project's backlog (the shape itself: skills/memory.md, "Backlog").

Usage: aid-backlog-check.py [--owner NAME] <backlog.md> [more…]
Prints `<file>:<line>: <what>` per defect, `notice` for housekeeping, and the item counts at the end.
Exit: 0 in order (notices included), 1 a defect of shape, 2 a file cannot be read or bad usage. Changes nothing;
standard library only. Item numbers are checked against the archive next to it (`backlog-archiv.md`) too, so a
retired number is never used again. --owner is the project's name for its owner (project.yaml `backlog.owner`),
accepted in `pro:` beside `majitel`. aid-plan-close-check.sh runs it for a project with `backlog.format: standard`.
The headings and keys are Czech on purpose: they are the format, one for every project a cockpit reads.
"""
from __future__ import annotations

import datetime
import re
import sys
from pathlib import Path

ADD, FIX, DONE = "Chci přidat", "K opravě", "Hotové"
SECTIONS = [ADD, FIX, DONE]
FIELDS = ["pro", "priorita", "zapsáno", "stav"]
OWNER = "majitel"
TITLE_MAX = 60
DONE_DAYS = 90
NUMBER = r"(?:[A-Z]+-)?\d+"
DATE = r"\d{4}-\d{2}-\d{2}"
# what a title or sentence for the owner must not carry: code in backticks, a file, a path, a commit, a task, plan or
# item number
TECHNICAL = re.compile(
    r"`|\b[\w-]+\.(?:py|md|sh|tsx?|jsx?|json|ya?ml|html|css|sql|toml|conf|service|txt)\b|(?<![\w/])[~.]?/[\w.-]+/"
    r"|\b(?=[0-9a-f]*\d)(?=[0-9a-f]*[a-f])[0-9a-f]{7,40}\b|\b[A-Z]{1,4}-?\d{2,}\b")


def as_date(text: str) -> datetime.date | None:
    try:
        return datetime.date.fromisoformat(text) if re.fullmatch(DATE, text) else None
    except ValueError:
        return None


def field_defect(key: str, value: str, owners: tuple) -> str | None:
    if key == "pro" and value not in (*owners, "agenti"):
        return f"pro: must be {', '.join(owners)} or agenti"
    if key == "priorita" and value not in ("vysoká", "střední", "nízká", "nevím"):
        return "priorita: must be vysoká, střední, nízká or nevím"
    if key == "zapsáno" and value != "nevím":
        when, _, who = value.partition(", ")
        if not who.strip() or not (when == "nevím" or as_date(when)):
            return "zapsáno: must be YYYY-MM-DD, who (unknown date or both: nevím)"
    if key == "stav":
        m = re.fullmatch(rf"odloženo do ({DATE})", value)
        if not (value == "čeká" or re.fullmatch(r"u Šéfa U\d+", value) or (m and as_date(m[1]))
                or re.fullmatch(r"odloženo: \S.*", value)):
            return "stav: must be čeká, u Šéfa U123, odloženo do YYYY-MM-DD or odloženo: <condition>"
    return None


def check(text: str, archive: str = "", today: datetime.date | None = None, owner: str = "") -> tuple[list, list, dict]:
    """(defects, notices, counts per section); a defect or notice = (line number, text)."""
    today = today or datetime.date.today()
    owners = (OWNER, owner) if owner and owner != OWNER else (OWNER,)
    defects, notices, counts = [], [], dict.fromkeys(SECTIONS, 0)
    seen, headings, section, item, fence = {}, [], None, None, ""

    def record_number(n, number, where=None):
        key = re.sub(r"\b0+(?=\d)", "", number)                  # IMP-001 and IMP-1 are one number to AID
        if key in seen:
            defects.append((n, f"number {number} is already {seen[key]}" + (", twice there" if where else "")))
        else:
            seen[key] = where or f"on line {n}"

    for m in re.finditer(rf"^(?:- |### )({NUMBER}) ", archive, re.M):
        record_number(1, m[1], "in the archive")

    def close_item():
        if not item:
            return
        for k in FIELDS:
            if k not in item["fields"]:
                defects.append((item["n"], f"{item['number']}: field {k} is missing"))
        if not item["sentence"] and not item["detail"]:
            defects.append((item["n"], f"{item['number']}: no sentence and nothing under Pro agenty, what is to be done is unknown"))
        if item["fields"].get("pro") in owners:
            if not item["plain"]:
                defects.append((item["n"], f"{item['number']}: an item for the owner has no plain sentence"))
            for n, t in [(item["n"], item["title"]), *item["sentence"]]:
                if m := TECHNICAL.search(t):
                    defects.append((n, f"{item['number']}: \"{m[0]}\" belongs under Pro agenty, the owner reads this line"))

    for n, r in enumerate(text.splitlines(), 1):
        mark = re.match(r" {0,3}(`{3,}|~{3,})(.*)", r)
        if m := mark:
            if not fence:
                fence = m[1]
            elif m[1].startswith(fence) and not m[2].strip():    # only the same or a longer mark closes; a shorter one is content
                fence = ""
        heading = None if fence else re.match(r"(#{1,3}) +(.*)", r)
        if heading and len(heading[1]) < 3:
            close_item()
            item = None
            if len(heading[1]) == 1:
                if n != 1:
                    defects.append((n, "only one # heading, on the first line"))
                continue
            section = heading[2].strip()
            headings.append(section)
            if section not in SECTIONS:
                defects.append((n, f"unknown section \"{section}\" (only {', '.join(SECTIONS)})"))
        elif heading:
            close_item()
            m = re.fullmatch(rf"({NUMBER}) (\S.*)", heading[2].strip())
            item = {"n": n, "number": m[1] if m else "?", "title": m[2] if m else heading[2], "fields": {}, "sentence": [],
                    "plain": False, "agents": False, "detail": False}
            if section in (ADD, FIX):
                counts[section] += 1
            else:
                defects.append((n, f"an item belongs under ## {ADD} or ## {FIX}"))
            if not m:
                defects.append((n, "the item is not ### NUMBER Title"))
                continue
            record_number(n, m[1])
            if len(m[2]) > TITLE_MAX:
                defects.append((n, f"{m[1]}: the title has {len(m[2])} characters, at most {TITLE_MAX}"))
        elif not r.strip() or section is None or section not in SECTIONS:
            continue
        elif section == DONE and item is None:
            m = re.fullmatch(rf"- ({NUMBER}) ({DATE}) \S.*", r)
            if not m or not as_date(m[2]):
                defects.append((n, "a done item is not - NUMBER YYYY-MM-DD sentence"))
                continue
            counts[DONE] += 1
            record_number(n, m[1])
            if (today - as_date(m[2])).days > DONE_DAYS:
                notices.append((n, f"{m[1]}: done for more than {DONE_DAYS} days, move it to the archive"))
        elif item is None:
            defects.append((n, "text outside an item"))
        elif item["agents"]:
            item["detail"] = item["detail"] or not mark    # an empty code block is no description
        elif not fence and r.startswith("####"):
            item["agents"] = True
            if r.strip() != "#### Pro agenty":
                defects.append((n, f"{item['number']}: the only subheading of an item is #### Pro agenty"))
        elif not item["sentence"] and (m := re.fullmatch(r"- (\w+): *(.*)", r)):
            k, value = m[1], m[2].strip()
            if k not in FIELDS:
                defects.append((n, f"{item['number']}: unknown field {k}"))
            elif k in item["fields"]:
                defects.append((n, f"{item['number']}: field {k} is there twice"))
            elif v := field_defect(k, value, owners):
                defects.append((n, f"{item['number']}: {v}"))
            item["fields"].setdefault(k, value)
            if k == "stav" and (m := re.fullmatch(rf"odloženo do ({DATE})", value)) and as_date(m[1]) and as_date(m[1]) < today:
                notices.append((n, f"{item['number']}: deferred until {m[1]}, that has passed"))
        else:
            if re.match(rf"- ({'|'.join(FIELDS)}):", r):
                defects.append((n, f"{item['number']}: a field after the sentence, it belongs right under the title"))
            item["sentence"].append((n, r))
            item["plain"] = item["plain"] or not (fence or mark)    # a code block is no sentence for the owner
    close_item()
    if not re.match(r"# +\S", text):
        defects.append((1, "the first line must be the heading # Backlog"))
    if fence:
        defects.append((len(text.splitlines()), "unclosed code block, the rest of the file cannot be read"))
    if [s for s in headings if s in SECTIONS] != SECTIONS:
        defects.append((1, f"the sections must be there once each, in this order: {', '.join(SECTIONS)}"))
    return sorted(defects), notices, counts


def main(args: list[str]) -> int:
    owner = ""
    if args[:1] == ["--owner"] and len(args) > 1:
        owner, args = args[1].strip(), args[2:]
    if not args or args[0].startswith("-"):
        print(__doc__)
        return 2
    code = 0
    for path in map(Path, args):
        try:
            text = path.read_text(encoding="utf-8")
            archive = "".join(a.read_text(encoding="utf-8") for a in path.parent.iterdir()
                              if a.name.lower() == f"{path.stem.lower()}-archiv.md")
        except (OSError, UnicodeDecodeError) as e:
            print(f"{path}: cannot be read - {e}")
            code = 2
            continue
        defects, notices, counts = check(text, archive, owner=owner)
        for n, v in defects:
            print(f"{path}:{n}: {v}")
        for n, v in notices:
            print(f"{path}:{n}: notice - {v}")
        print(f"{path}: " + " · ".join(f"{s} {c}" for s, c in counts.items()) + f" · defects {len(defects)}")
        code = max(code, 1 if defects else 0)
    return code


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
