# Contributing to AID

The rules a change to this repository has to respect: what to update when the
plugin changes, how a release is cut, how the testbed and the test tiers work,
and where plugin issues reported by projects go. This file is public and is
what the enforcement registry cites; the private, machine-specific context for
Claude Code sessions lives in the untracked `CLAUDE.md` next to it.

## Ground rules

- **Language:** English for all plugin code and documentation
- **Plugin manifest:** `plugins/aid-orchestrator/.claude-plugin/plugin.json`
- **Testing:** Use `/plugin validate .` from repo root to validate marketplace

### AID Architecture Principles

Before introducing new detection capability into the plugin (compliance check,
gate, telemetry signal, audit field), consult
[`docs/plans/AID-v3-principles.md`](docs/plans/AID-v3-principles.md) for binding
architectural principles. Each detection capability MUST specify its enforcement
mechanism (FSM precondition / out-of-band hard fail / PM confirmation gate) at
design time, not "later". Principle #1 — *Detector without Enforcement is
Decoration* — is anchored to the P026 (WAN, 2026-05-13) incident where a
working detector flagged correctly but PM merged anyway because no enforcement
was wired.

This document governs aid-orchestrator-internal design work only. It is not
distributed with the plugin and does not bind consumer projects.

### On Plugin Changes — Mandatory Updates

When modifying plugin files (`plugins/aid-orchestrator/`), always update:

1. **CHANGELOG.md** — both root and `plugins/aid-orchestrator/CHANGELOG.md` — **must be identical** (see format below)
2. **`Last Updated` date** — in modified skill files (footer `**Last Updated:** YYYY-MM-DD`)
3. **`defaults/` sync** — if defaults files changed, note in CHANGELOG; `.aid-o/` in target projects will catch up via `/aid-init` upgrade
4. **Authoring standards** — new or substantially-revised `skills/*.md` must follow
   `skills/skill-writing.md`; new/revised `commands/*.md` must follow `skills/command-writing.md`.
   The mechanical subset is enforced by `scripts/aid-lint-skill.sh`, run over every skill +
   command by `scripts/tests/test-skill-lint.sh` (part of the suite). New files must lint clean;
   pre-standard files are grandfathered (structural findings advisory) until substantively revised —
   when you bring one up to standard, remove it from the GRANDFATHERED list in that test.
5. **Register + document every enforcement** — any new detection capability (FSM precondition,
   structural check, gate, severity-routed compliance key, dispatch guard, policy toggle) MUST
   be recorded in the enforcement registry (`plugins/aid-orchestrator/defaults/enforcement-registry.yaml`)
   with its `type`/`source`/`instruction`/`severity`/`surface`, and its enforcement mechanism named
   at design time per [`docs/plans/AID-v3-principles.md`](docs/plans/AID-v3-principles.md) §1
   (*Detector without Enforcement is Decoration*). New contributor-facing reference: `docs/extending-aid.md`.

### CHANGELOG Format Standard

Both CHANGELOGs (`CHANGELOG.md` root and `plugins/aid-orchestrator/CHANGELOG.md`) follow [Keep a Changelog](https://keepachangelog.com/) with this entry format:

```
## [X.Y.Z] — YYYY-MM-DD

### Added
- **Feature Name** — description of what was added and why it matters

### Changed
- **Component Name** — what changed and the effect

### Fixed
- **Bug Name** — what was broken and how it was fixed

### Removed
- **Component Name** — what was removed and why
```

**Rules:**
- Every entry starts with `- **Bold Name** — description` (em dash, not colon)
- Description is one sentence, specific enough to understand without reading code
- No trailing Task/Issue IDs in entries (those belong in commit messages, not CHANGELOG)
- Group related changes into a single entry when they form one logical feature
- Root and plugin CHANGELOGs are **always identical** — write one, copy to the other
- Sections appear in order: Added → Changed → Fixed → Removed (omit empty sections)

### README Roadmap Update

When releasing a new version, update the `## Roadmap` section in root `README.md`:

```markdown
## Roadmap

- **vX.Y.Z** (current) — one-line summary of major features in this version
- **vA.B.C** — previous version summary
- ...
```

Keep the 3 most recent versions. Older versions are documented only in CHANGELOG.

## Version Management

### Single Source of Truth

The **CHANGELOG header** (`## [X.Y.Z]`) is the single source of truth for the plugin version.
Individual skill/agent/command files do NOT contain version numbers — only `**Last Updated:**` dates.

### Version File Registry — the 8 release-boundary locations

Every push to main MUST ensure these 8 locations are in sync. **Seven of them
carry the version number; location 8 does not** — it is a fixed licence line in
the same README the release edits, and the checker asserts its PRESENCE, byte
for byte. It rides along in this registry so one release-boundary command covers
it; it can never "agree with" a version, because it holds none.

| # | File | Field | Update Method |
|---|------|-------|---------------|
| 1 | `CHANGELOG.md` | `## [X.Y.Z]` header | Manual (source of truth) |
| 2 | `plugins/aid-orchestrator/CHANGELOG.md` | `## [X.Y.Z]` header | Manual (copy of #1) |
| 3 | `.claude-plugin/marketplace.json` | `metadata.version` | JSON field |
| 4 | `.claude-plugin/marketplace.json` | `plugins[0].version` | JSON field |
| 5 | `plugins/aid-orchestrator/.claude-plugin/plugin.json` | `version` | JSON field |
| 6 | `plugins/aid-orchestrator/README.md` | `- **Plugin:** X.Y.Z` | Regex |
| 7 | `README.md` | `- **vX.Y.Z** (current)` | Regex |
| 8 | `README.md` | `AGPL-3.0-only — see [LICENSE](LICENSE)` (no version — presence only) | Exact line |

This table is the human definition of the 8 locations;
`plugins/aid-orchestrator/scripts/tests/verify-version-files.sh` carries its own
hard-coded copy of the same list and does **not** parse this file, so a location
added here must be added to the script by hand or it goes unchecked. There is no
`defaults/policies/release-policy.yaml` (an earlier version of this file cited
one that does not exist).

**What `aid-release.sh` covers, and what stays manual.** In *this* repository the
script bumps its version source, `plugin.json` (location 5), writes the entry into
root `CHANGELOG.md` (location 1), and then walks `versioning.files[]` in the tracked
`.aid-o/config/project.yaml`, which as of 2026-09-20 lists locations 2, 3 and 4
(plugin `CHANGELOG.md`, both `marketplace.json` fields). **Locations 6-8 — the two
README lines and the licence line — are edited by hand every release**, and the
checker below is what catches a hand that forgot. (An earlier version of this text
claimed the repo had no `project.yaml`; it does, and it has since P089.)

**Pre-push check (release boundary):** Before pushing a release, run the checker —
not a set of eyeball greps:
```bash
bash plugins/aid-orchestrator/scripts/tests/verify-version-files.sh <new_version> --baseline <old_version>
```
`<new_version>` is mandatory and `--baseline` is optional (it adds the "the
version actually moved" assertion). Three exits, and they are not the same thing:

- **0** — every check passed: the seven version-carrying locations all show
  `<new_version>`, the licence line is present, and both CHANGELOGs carry an
  identical entry for it.
- **1** — checks ran and something failed. One `FAIL:` line **per failed check**
  (not one line total), then an `OVERALL: FAIL — N check(s) failed` summary. Not
  every FAIL names a location: the two CHANGELOG sections differing, a missing
  CHANGELOG entry and the baseline assertion are checks about content, not about
  a registry row.
- **2** — usage error (no `<new_version>`, an unknown flag, an unreachable
  `--project-root`, or `jq` missing). Prints usage or an `ERROR:` line and **no
  `FAIL:` line at all** — nothing was checked, so nothing disagreed.

This is an **invocation-time, release-boundary** check, deliberately not a CI gate
and not a member of the test suite: the version-carrying locations legitimately
diverge in the middle of development, so a suite-wide run would fail every
non-release commit. Its logic is regression-tested in
`scripts/tests/bats/test-aid-release-seal.bats`; what is unenforced is that a
human runs it. Registered as `version_registry_sync` in the enforcement registry
with `severity: advisory`, which is what an unrun check is worth.

## Release Workflow

1. Write CHANGELOG entry in root `CHANGELOG.md` with new `## [X.Y.Z]` header
2. Copy entry to `plugins/aid-orchestrator/CHANGELOG.md` (must be identical)
3. Bump version in all 6 remaining files (#3-#8 from registry above)
4. Update root `README.md` Roadmap section (add new version line, move previous down)
5. Commit: `release: vX.Y.Z — one-line summary`
6. Tag LOCALLY: `git tag -a vX.Y.Z -m "Release vX.Y.Z"` — the pre-push guard reads the
   release range from the local tags, so main cannot be pushed without it
7. **Run the testbed against the release commit BEFORE pushing main**
   (`verify.sh --plugin <checkout>/plugins/aid-orchestrator`) — the ONE testbed run of a
   release. Since 27. 9. 2026 the `claude-aid-o` marketplace auto-updates (`autoUpdate: true`
   in `~/.claude/plugins/known_marketplaces.json`, PM 1A): every session that starts after
   the push takes main as it is, so nothing untested may reach main. Red testbed: fix, re-run,
   only then push.
8. Push main only: `git push origin main`, then update the plugin here (see below; the
   sessions of other windows pick it up at their next start, a running one with `/reload-plugins`)
9. Push the tag: `git push origin vX.Y.Z`
10. GitHub Release, notes cut from the CHANGELOG:
    `awk '/^## \[X.Y.Z\]/{f=1;next} /^## \[/{f=0} f' CHANGELOG.md | gh release create vX.Y.Z --title "vX.Y.Z — summary" --notes-file -`

### Plugin Update — MANDATORY after every push

After pushing to GitHub, update the plugin cache in every project that uses it:

```bash
# Step 1: Try the standard update command
claude plugin update aid-orchestrator@claude-aid-o

# Step 2: If step 1 reports "already at latest" but version is wrong, force-refresh:
git -C ~/.claude/plugins/marketplaces/claude-aid-o fetch origin && git -C ~/.claude/plugins/marketplaces/claude-aid-o reset --hard origin/main
```

Then restart Claude Code (close and reopen IDE/terminal) to load the new version.

**Why:** Claude Code caches plugins as shallow git clones in `~/.claude/plugins/marketplaces/`.
The `plugin update` command runs `git fetch` but may not update the working tree (known issue).
The force-refresh command resets the cached clone to match the remote.

**Verification:** After restart, run `/aid-help` and check the version matches.

## The testbed — `/opt/eco/projects/aid-testbed`

A separate, permanent project whose only reason to exist is to ask: **does AID
still do what it promised, on a repository it was NOT written against?**

Run it after any change that touches planning, gates or hooks:

```bash
/opt/eco/projects/aid-testbed/bin/verify.sh                    # deterministic, no API
/opt/eco/projects/aid-testbed/bin/verify.sh --live             # also what needs a real session
/opt/eco/projects/aid-testbed/bin/verify.sh --plugin <dir>     # a working tree instead of the install
```

**Why it is not more tests inside this repo.** The plugin's own suites are green
and all stop at the same boundary: none of them can watch a real project being
planned. The testbed is a real project with its own layout, its **own standards
map** and its own documentation surface (`prirucka/`, not `docs/`) — so anything
this repository's shape is baked into fails there and nowhere else. That is not
hypothetical: v2.88.1 existed because `aid-standards-map.sh` carried this
repository's path table, and v2.89.2 because `/aid-init` never created
`counter.yaml`, which only a project that had never had a plan could show.

**Half of its checks expect a REFUSAL.** `fixtures/plan-sabotaged.md` carries one
deliberate defect per mechanism, because a gate that never refuses anything is
indistinguishable from a gate that is not wired at all.

**It verifies the INSTALLED plugin by default**, not a working tree. What a user
runs is what is installed, and the two came apart once already: v2.89.0 was
pushed, tagged and released while the ACTIVE installed version was still 2.77.3,
so none of its hooks existed. The canary caught it; nothing else would have.

**`expected/fingerprint.yaml` is written BEFORE a run.** A verification that
decides afterwards what counts as success proves nothing. The same file carries
`known_findings` — defects the harness knows about and deliberately does not
fail on, because they are waiting for a decision and a harness that cries wolf
every run stops being read.

**What it cannot measure is printed on every run**, so absence is never mistaken
for a pass: a continuity capsule across a real compaction (a compaction cannot
be triggered on demand) and the subagent protocol notice reaching a real role
agent (the mechanism is measured, that delivery is not).

## Problémy pluginu hlášené projekty (aid-plugin-issues)

Každý projekt, který AID používá, má soubor `.aid-o/work/aid-plugin-issues.md`
(vzniká sám při `plan-start` a každém `init`; pravidla kdy a jak psát má v
hlavičce). Píší do něj agenti i controller, když se špatně chová **AID sám** –
ne projekt. Soubor projektu je jediný záznam: rozhodnutí se píše do něj.

**Přehled:** `bash bin/aid-plugin-issues-collect.sh` projde
`/opt/eco/projects/*/.aid-o/work/aid-plugin-issues.md` a vypíše body bez
rozhodnutí (HOTOVO / ZAMÍTNUTO / ČÁSTEČNĚ / UŽ ŘEŠENO) s číslem řádku. Nic
nezapisuje a nic nekopíruje; body se značkou ČEKÁ NA DŮKAZ vypíše zvlášť, s počtem výskytů; bod označený jen `PŘEVZATO` (starý sběr) je
pořád otevřený. Poslední roztřídění: `docs/plans/plugin-issues-triage-2026-09-23.md`.

**Příčina, ne záplata (PM 25. 9. 2026).** Opravuje se příčina, ne hlášený
příznak. U každého bodu se pojmenuje příčina a doloží (kód, data, reprodukce)
a oprava míří na celou třídu chyby: hlášený příklad je jen jedna její varianta
(rozbor P097–P102: 11 ze 14 nálezů z dalších kol revize byly další varianty
díry, kterou předchozí oprava zalepila jen v hlášeném místě). Když příčina
doložená není, bod se neopravuje naslepo ani se nepřidává další kontrola
„pro jistotu“: dostane značku `> **ČEKÁ NA DŮKAZ (datum):** domněnka · co by
ji potvrdilo · kdy se vrátit` a čeká na další výskyty.

**Postup:**
1. Každý bod ověřit v kódu, najít a doložit příčinu a nechat nezávisle
   posoudit Codexem (reálná chyba / dokumentace / design / už opraveno /
   příčina nedoložená).
2. Předložit PM lidsky: co se děje, možnosti, doporučení, proč – PM rozhodne.
   Nic nejde do backlogu bez tohoto popisu.
3. Schválené opravy: návrh → Codex → oprava → Codex → merge cesta (t0+t1) → vydání.
4. Výsledek dopsat pod bod v souboru projektu:
   `> **HOTOVO vX.Y.Z (datum):** co se změnilo` / `> **ZAMÍTNUTO:** proč` /
   `> **ČÁSTEČNĚ …**` / `> **UŽ ŘEŠENO …**` / `> **ČEKÁ NA DŮKAZ …**` — řádek
   hned pod nadpisem bodu, jen tenhle tvar sběrač pozná. Bod bez značky je
   nerozhodnutý. Soubor projektu je jeho záznam, nikdy se nemaže.
   Nový bod, který je dalším výskytem bodu s ČEKÁ NA DŮKAZ (v kterémkoli
   projektu), dostane `> **UŽ ŘEŠENO (datum):** další výskyt bodu <projekt,
   řádek>` a pod ten čekající bod se připíše řádek
   `**Další výskyt:** datum · projekt · co se stalo`. Sběrač vypíše čekající
   body zvlášť s počtem výskytů; od dvou výskytů (nebo s novým měřením) se
   bod znovu posoudí.
5. Designové body, které PM schválil odložit, dostanou řádek `IMP-NNN`
   v `.aid-o/work/backlog.md` s odkazem na projekt a číslo bodu. Číslo dá
   `bash plugins/aid-orchestrator/scripts/aid-fsm.sh alloc imp-id` (se zámkem;
   ručně vybraná čísla se ve dvou oknech srazila).

## Conventions

### Test tiers (P081 — AID is the ecosystem pilot)

Binding source: `/ecosystem/specs/test-standard`
(`/opt/eco/docs/docs/ecosystem/specs/test-standard.md`).

Every test suite declares its tier in its leading comment block, once:

    #!/usr/bin/env bats
    # aid-tier: t1

What each tier holds, and the per-case limits, are the standard's — read them
there, they are not copied here (a copy drifted once: AID kept only "under 2 s"
and filled T0 with 51 behaviour suites; PM 15. 10. 2026). What is AID's own:

| Tier | In AID | Budget as measured sums (the lint) | When it runs |
|------|--------|------------------------------------|--------------|
| `t0` | `test-static.bats` and the agent cards | 30 s | merge path |
| `t1` | every behaviour suite of one subject | 450 s (T0 + T1 + the runner's ~95 s ≤ 10 min of real run) | merge path — this is what blocks a merge |
| `t2` | cross-component, or over the T1 budget (header says why) | none | nightly, 21:00 UTC = 23:00 Prague |

T0 is a kind, not a price: a fast behaviour test is still T1 (ecosystem standard;
PM 15. 10. 2026, when 51 behaviour suites sat in T0 and it ran 4 min of its 2).
A solo release runs the project's `tier_lint` gate too (`aid-release.sh`), so a
release outside a plan cannot ship a merge path over its budget.

Tier follows measured cost and scope — never importance, and never a wish to
avoid blocking. `aid-test-tier-assign.sh` proposes from measurements and
enforces the aggregate budgets by demoting; `aid-test-tier-lint.sh` enforces
that every suite carries exactly one tag, that no filename carries a plan
number, that no tier is cheaper than its newest measurement supports, and that
the measured T0 and T1 suites fit their whole-tier budgets (`lib/aid-test-tier.sh`). That last check is
the `tier_lint` gate of every plan here, reading the nightly journal
(`/opt/eco/data/aid-nightly/aid-orchestrator/test-durations.jsonl`); when it
fails, run `aid-test-tier-assign.sh` with `AID_DURATIONS_DIR` pointing there and
restamp the tags it moves. Each suite was cheap on its own while the merge path
grew from 17 to 42 minutes in a month (2026-08-20 to 09-23), because nothing
checked the sum.

A suite whose cases each build their own `mktemp` project can run them side by
side: one header line `# aid-bats-jobs: N` and `run-all-tests.sh` passes `--jobs N`
to bats (needs GNU parallel; absent, the suite runs serially). The journal then
records the suite's wall clock, not the sum of its cases, because the sum is not
what a merge waits for. `test-aid-fsm.bats` uses it (254 s → 55 s, 18. 12. 2026).

`scripts/tests/tier-core.txt` is the core the budget never pushes off the merge
path: the suites that guard what every plan runs through (PM, 2026-09-24).
Every line there is minutes on every merge; the rest is chosen by cost.

A tag and not a `tests/t0|t1|t2/` directory: directories were costed at ≈420
literal path references (registry `test:` fields, catalog join keys, CI jobs,
gate commands). Re-open only with a plan that counts again.

A suite filename states its subject, never the plan that produced it, and so
does a case name: a case added since the last tag whose name carries a plan,
finding or backlog number (`P111`, `CP2 F3`, `IMP-612`) stops `aid-release.sh`
before it changes anything, as `plan-finalize --stage gates` stops a plan. A
solo build marks its one-off checks exactly as a plan does (`skills/plan-writing.md`,
"Tests are designed, not counted") and deletes them before the merge.
Provenance goes in the header. `scripts/tests/tier-lint-allowlist.txt` holds
sanctioned exceptions and is currently empty.

The merge path is T0 + T1. The full portfolio runs nightly
from the maintainer's scheduler on eco-dev, over a fresh clone of `main`
(`services/scripts/aid-testy-denne.sh`, a private repository), writes
`/opt/eco/data/aid-nightly/aid-orchestrator/<date>.json`, reports red once with
a streak, and shows one line in `/aid-status`.

Cross-project ownership (from the standard, anchored here for the successor):
the project that owns the code owns its tests and its nightly hour. A
cross-project suite belongs to the project whose behaviour it asserts, not to
whoever wrote it.
