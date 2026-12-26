#!/usr/bin/env bats
# aid-tier: t1
# test-aid-backlog-check.bats — the shape of the project's backlog: aid-backlog-check.py stops every defect that can
# be read from the text, and aid-plan-close-check.sh refuses a close over it only in a project whose settings say the
# backlog is in the common shape. Bound to skills/memory.md, "Backlog". Origin: U302 (rules taken over from the eco
# services' own checker, U300).

setup() {
  PLUGIN_DIR="$(cd "$(dirname "$BATS_TEST_FILENAME")/../../.." && pwd)"
  CHECK="$PLUGIN_DIR/scripts/aid-backlog-check.py"
  CLOSE="$PLUGIN_DIR/scripts/aid-plan-close-check.sh"
  TMP="$(mktemp -d)"
  WORK="$TMP/.aid-o/work"; CFG="$TMP/.aid-o/config/project.yaml"
  mkdir -p "$WORK" "${CFG%/*}"
  git -C "$TMP" init -q -b main
  cat > "$WORK/backlog.md" <<'MD'
# Backlog

A short introduction is free.

## Chci přidat

### B-171 Připomínka předem: dnes večer namočte cizrnu
- pro: Jana
- priorita: nízká
- zapsáno: 2026-12-22, Jana
- stav: čeká

Aplikace den předem řekne, co připravit.

#### Pro agenty
Code in `api/app.py`, see U123.
```bash
### not an item
## not a section
```

### 7 Druhá věc bez předpony
- pro: agenti
- priorita: nevím
- zapsáno: nevím
- stav: odloženo: až bude třetí účet

#### Pro agenty
~~~~
## sample
```
### 8 not an item either
~~~~

## K opravě

### IMP-731 Klik mimo formulář smaže rozepsané
- pro: majitel
- priorita: vysoká
- zapsáno: nevím, Jana
- stav: u Šéfa U301

Po kliknutí vedle okna se formulář zavře a text je pryč.

## Hotové
- B-215 2026-12-24 Potraviny mají správné gramy na lžičku
MD
}

teardown() { rm -rf "$TMP"; }

_converted() { printf 'project_name: x\nbacklog:\n  format: standard\n  owner: Jana\n' > "$CFG"; }
_close() { run bash "$CLOSE" P046 --project-root "$TMP"; }

@test "a file in the shape passes, code blocks hold no items, and the counts are printed" {
  run python3 "$CHECK" --owner Jana "$WORK/backlog.md"
  [ "$status" -eq 0 ]
  [[ "$output" == *"Chci přidat 2 · K opravě 1 · Hotové 1 · defects 0"* ]]
}

@test "every defect of shape is named" {
  run python3 - "$CHECK" "$WORK/backlog.md" <<'PY'
import datetime, importlib.util, sys
sys.dont_write_bytecode = True
spec = importlib.util.spec_from_file_location("c", sys.argv[1]); c = importlib.util.module_from_spec(spec); spec.loader.exec_module(c)
good = open(sys.argv[2], encoding="utf-8").read()
day = datetime.date(2026, 12, 26)
bad = 0
for old, new, expect in [
    ("- priorita: nízká\n", "", "field priorita is missing"),
    ("- pro: Jana", "- pro: všichni", "pro: must"),
    ("- priorita: nízká", "- priorita: P1", "priorita: must"),
    ("- zapsáno: 2026-12-22, Jana", "- zapsáno: 22. 12. 2026, Jana", "zapsáno: must"),
    ("- zapsáno: 2026-12-22, Jana", "- zapsáno: 2026-02-30, Jana", "zapsáno: must"),
    ("- zapsáno: 2026-12-22, Jana", "- zapsáno: 2026-12-22", "zapsáno: must"),
    ("- stav: čeká", "- stav: implementing", "stav: must"),
    ("- stav: čeká", "- stav: odloženo do 2027-13-01", "stav: must"),
    ("- stav: čeká", "- stav: čeká\n- stav: čeká", "field stav is there twice"),
    ("- stav: čeká", "- stav: čeká\n- owner: Jana", "unknown field owner"),
    ("### B-171 Připomínka", "### Připomínka", "not ### NUMBER Title"),
    ("### 7 Druhá", "### B-0171 Druhá", "number B-0171 is already on line"),
    ("- B-215 2026", "- B-171 2026", "number B-171 is already on line"),
    ("Druhá věc bez předpony", "x" * 61, "title has 61 characters"),
    ("namočte cizrnu", "z app.py", "app.py"),
    ("Aplikace den předem", "Podle U123 aplikace", "U123"),
    ("Aplikace den předem řekne, co připravit.\n", "", "no plain sentence"),
    ("Aplikace den předem řekne, co připravit.\n", "~~~\nx = 1\n~~~\n", "no plain sentence"),
    ("#### Pro agenty", "#### Technical", "only subheading"),
    ("Aplikace den předem", "Aplikace den předem\n- stav: hotovo", "a field after the sentence"),
    ("## sample\n```\n### 8 not an item either\n", "", "nothing under Pro agenty"),
    ("## K opravě", "## Bugs", "unknown section"),
    ("## Hotové\n", "", "the sections must be there"),
    ("## Chci přidat\n", "## Chci přidat\n\nA loose paragraph.\n", "text outside an item"),
    ("- B-215 2026-12-24 ", "- B-215 ", "a done item is not"),
    ("not a section\n```", "not a section", "unclosed code block"),
    ("# Backlog\n", "", "the first line"),
]:
    assert old in good, old
    found = " | ".join(v for _, v in c.check(good.replace(old, new, 1), "", day, "Jana")[0])
    if expect not in found:
        bad += 1; print(f"NOT CAUGHT: {expect!r} in {found!r}")
defects, notices, _ = c.check(good.replace("2026-12-24", "2026-09-01").replace("- stav: čeká", "- stav: odloženo do 2026-12-01"), "", day, "Jana")
if defects or len(notices) != 2:
    bad += 1; print("housekeeping must only notice:", defects, notices)
sys.exit(bad)
PY
  echo "$output"
  [ "$status" -eq 0 ]
}

@test "the owner's name is accepted only when the project declares it" {
  run python3 "$CHECK" "$WORK/backlog.md"
  [ "$status" -eq 1 ]
  [[ "$output" == *"B-171: pro: must be majitel or agenti"* ]]
}

@test "a number retired to the archive is not used again, and an unreadable file is exit 2" {
  printf '# Archiv\n- IMP-0731 2026-01-01 Stará věc\n' > "$WORK/backlog-archiv.md"
  run python3 "$CHECK" --owner Jana "$WORK/backlog.md"
  [ "$status" -eq 1 ]; [[ "$output" == *"number IMP-731 is already in the archive"* ]]
  run python3 "$CHECK" "$WORK/missing.md"
  [ "$status" -eq 2 ]
}

@test "close: a converted backlog in shape passes" {
  _converted; _close
  [ "$status" -eq 0 ]; [[ "$output" == *"PASS  [backlog]"*"defects 0"* ]]
}

@test "close: a converted backlog with a defect is refused with its line, one failure per defect" {
  _converted
  sed -i 's/^- priorita: vysoká$/- priorita: P1/; s/2026-12-24/2026-01-24/' "$WORK/backlog.md"
  local line; line="$(grep -n 'priorita: P1' "$WORK/backlog.md" | cut -d: -f1)"
  _close
  [ "$status" -eq 1 ]
  [[ "$output" == *"FAIL  [backlog] .aid-o/work/backlog.md:${line}: IMP-731: priorita: must be"* ]]
  [[ "$output" == *"1 blocking failure(s)"* ]]
}

@test "close: a converted backlog that lost its section heading, or the whole file, is refused" {
  _converted
  sed -i '/^## Chci přidat$/d' "$WORK/backlog.md"
  _close
  [ "$status" -eq 1 ]; [[ "$output" == *"FAIL  [backlog]"*"the sections must be there"* ]]
  rm "$WORK/backlog.md"; _close
  [ "$status" -eq 1 ]; [[ "$output" == *"FAIL  [backlog]"*"cannot be read"* ]]
}

@test "close: a project not converted yet gets one line and closes over its old file" {
  printf '# AID Backlog\n\n## Bugs\n| IMP-1 | x |\n' > "$WORK/backlog.md"
  printf 'project_name: x\n' > "$CFG"; _close
  [ "$status" -eq 0 ]; [ "$(grep -c '\[backlog\]' <<< "$output")" -eq 1 ]; [[ "$output" == *"INFO  [backlog]"* ]]
  rm "$CFG"; _close
  [ "$status" -eq 0 ]
}

@test "close: settings that cannot be read, or name an unknown shape, never pass for an unconverted project" {
  printf 'backlog: [format: standard\n' > "$CFG"; _close
  [ "$status" -eq 1 ]; [[ "$output" == *"FAIL  [backlog] cannot read"* ]]
  printf 'backlog:\n  format: Standard\n' > "$CFG"; _close
  [ "$status" -eq 1 ]; [[ "$output" == *"unknown backlog.format"* ]]
  local v
  for v in false '"null"' '""'; do
    printf 'backlog:\n  format: %s\n' "$v" > "$CFG"; _close
    [ "$status" -eq 1 ]; [[ "$output" == *"unknown backlog.format ${v} in"* ]]
  done
}
