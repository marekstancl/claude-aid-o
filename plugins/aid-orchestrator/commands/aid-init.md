---
name: aid-init
description: Create or upgrade the .aid-o/ workspace (base manifest, idempotent)
user_invocable: true
---

Initialize a new `.aid-o/` workspace or upgrade an existing v1.x workspace to the v2.0 structure.

**Ownership:** `/aid-init` **creates** the workspace and its initial files, and owns the
migration/upgrade paths. `/aid-setup` **mutates** those files afterwards (presets, integration
toggles, CLAUDE.md, stack re-detection). `/aid-init` re-runs never rewrite a file that already
exists — the one narrow, PM-confirmed exception is the additive `gate_profiles` append documented
below. `/aid-setup` never creates the workspace and never runs migrations.

## Usage

> **Resolve `$AID_PLUGIN_PATH` before running anything below.** Nothing sets it
> for you — not the plugin, not the workspace, not your shell. Every command
> here would otherwise fail with "file not found", and the reader is left to
> work the path out (which is how this survived unnoticed: a model usually
> does). The workspace records it, and this is the same source
> `commands/aid-run.md` §PRE-FLIGHT already uses:
>
> ```bash
> _aid_installed="$(jq -r '.plugins["aid-orchestrator@claude-aid-o"][0].version' \
>                   ~/.claude/plugins/installed_plugins.json 2>/dev/null)"
> AID_PLUGIN_PATH="$(yq -r '.plugin_path' "$(git rev-parse --show-toplevel)/.aid-o/config/plugin.yaml")"
> # The workspace PINS a version and old copies stay on disk, so "the file is
> # there" is not "the file is current": on 2026-08-24 a session ran its first
> # commands against 2.89.1 while 2.90.0 was the installed one. Compare, do not
> # assume.
> [[ -n "$_aid_installed" && "$AID_PLUGIN_PATH" != *"/$_aid_installed" ]] \
>   && AID_PLUGIN_PATH="$HOME/.claude/plugins/cache/claude-aid-o/aid-orchestrator/$_aid_installed"
> test -f "$AID_PLUGIN_PATH/scripts/aid-fsm.sh" || echo "no plugin at $AID_PLUGIN_PATH — run /aid-init"
> ```


```
/aid-init                   # auto-detect mode (recommended)
/aid-init --upgrade         # upgrade existing v1 .aid-o/ to v2
```

## Files Created

There is exactly ONE base manifest — the set a fresh `/aid-init` always produces — plus two
separately labelled categories that are deliberately NOT part of the base count: **git hooks**
(consumer-repo files AID owns only within its markers) and **conditional writes** (written only
when a condition holds).

### Base manifest

```
<project root>/
  .gitignore              # created if missing; otherwise per-line backfill of AID entries
.aid-o/
  config/
    project.yaml          # auto-detected: name, type, languages, test_cmd, lint_cmd, build_cmd
    permissions.yaml      # default: autonomous_mode: false
    execution.yaml        # gate definitions, composed eagerly from detected stacks
    plugin.yaml           # resolved plugin_path + discovered_at + dispatch_mode
    check-severity.yaml   # compliance-check severity registry (copied from defaults)
    counter.yaml          # sequential id counters, seeded at 0
    orchestration.yaml    # the project's step cap: dispatch.max_parallel: 3 (see /aid-setup parallel)
  work/
    active.md             # GENERATED stream index (never hand-written)
    backlog.md            # the project's backlog (Chci přidat / K opravě / Hotové, see skills/memory.md)
    timeline.jsonl        # empty — first event written by /aid-run
  plans/                  # empty directory (for P-NNN plan files)
  tasks/                  # empty directory (for EPIC task files, formerly 02-epics/)
  config/                 # (created above)
  work/quick/             # empty directory (for Q-NNN quick logs from /aid-do)
  work/evidence/          # empty directory (for run evidence)
```

**Total: 10 files under `.aid-o/` + 4 empty directories = 14 items.** This is the only count
statement in this document; every other place that describes the fresh-init product refers back
to it rather than restating a number.

Two things in the block above are deliberately NOT in that number, and the reasons are the
document's own rules rather than convenience:

- **`.gitignore`** is a consumer-repo file that AID backfills per line — the identical category
  as the git hooks below, which this document already excludes. Counting one and excluding the
  other would be the same inconsistency this section exists to remove.
- **`config/` and `work/` are not empty** — they hold the ten files. The four genuinely empty
  directories are `plans/`, `tasks/`, `work/quick/` and `work/evidence/`. An earlier draft of
  this line said "5 empty directories" while listing `config/` among them, which was false on
  its face.

### Git hooks (not counted above)

`.git/hooks/pre-commit` and `.git/hooks/pre-push` are consumer-repo files that AID installs and
upgrades, but owns only **within its own marker block** — see "Git Hook Installation" below. They
are excluded from the base count because they are not `.aid-o/` workspace content and because a
project may legitimately carry its own hook logic outside the markers.
Since 3.16.0 `plan-start` and `plan-run` also refresh that block when it is older than the installed
plugin's (`scripts/lib/aid-project-refresh.sh`: the block gets an `# aid-hook-version:` line, a newer one is
never lowered, a development plugin path refreshes nothing) and move `.aid-o/config/plugin.yaml`
`plugin_path` off a version that is no longer on disk (an existing pin stays). A tracked or symlinked hook and one without exactly one block are only warned about. `/aid-init` is still what installs a missing hook.

### Conditional writes (not counted above)

| File | Written when |
|------|--------------|
| `.aid-o/config/integrations.yaml` | the Qdrant memory integration is detected as available — `/aid-init` writes only `memory.enabled: true` at creation |
| `.gitattributes` | always, through `aid_plugin_issues_gitattributes <root>` (`scripts/lib/aid-plugin-issues.sh`): one line `.aid-o/work/aid-plugin-issues.md merge=union`, appended when absent, idempotent — the diary merges as a union at freeze instead of conflicting (P109) |

Run it on every `/aid-init` (create and upgrade); it resolves the state root itself, so a
worktree or a subdirectory writes the primary checkout's `.gitattributes`:

```bash
bash -c 'source "$AID_PLUGIN_PATH/scripts/lib/aid-plugin-issues.sh" && aid_plugin_issues_gitattributes "$(aid_state_root)"'
```

It prints `gitattributes: merge=union present`; an unwritable `.gitattributes` is a warning,
never a stop.

### Where `.aid-o/` is created

`.aid-o/` lives at the **state root** resolved per `lib/aid-roots.sh` semantics: the primary
checkout, never a linked worktree. This is the same contract `commands/aid-status.md` documents.
Running `/aid-init` from inside `.aid-worktrees/plan-*` therefore initializes (or refreshes) the
**primary checkout's** `.aid-o/`, not a second workspace inside the worktree — a linked worktree
never gets its own state directory. The git hooks installed by this command resolve the same root
inline via `git rev-parse --git-common-dir`, so a commit made from a plan worktree is guarded by
the primary checkout's state.

### .gitignore (copied from defaults/.gitignore)

Appended to project root `.gitignore` (or created if missing). Content:

```gitignore
# AID Orchestrator — runtime artifacts (not versioned)
# Design artifacts (plans, tasks, config) ARE versioned

# Runtime evidence and execution logs
.aid-o/work/evidence/
.aid-o/work/quick/
.aid-o/work/timeline.jsonl

# Runtime queue state
.aid-o/config/queue.yaml

# Interim brainstorming notes (temporary, deleted after plan completion)
.aid-o/work/interim-*.md

# Legacy v1 structure
.aid-o/04-engine/

# Per-plan execution worktrees (P074)
.aid-worktrees/

# Runtime state AID writes while it runs: caches, locks, logs, pointers (3.9.1; the list a FSM check
# otherwise saw as "uncommitted changes" — Trading 9. 10. 2026). The plans' own records (plan-state/,
# brainstorm/), backlog.md and aid-plugin-issues.md are NOT here: a project decides to version them.
.aid-o/work/audit-log.jsonl
.aid-o/work/lifecycle-migration.log
.aid-o/work/active.md
.aid-o/work/active.md.pre-index
.aid-o/work/active-runs.json
.aid-o/work/active-run-pointer.json
.aid-o/work/auto-mode-state.yaml
.aid-o/work/codex-probe.json
.aid-o/work/test-durations.jsonl
.aid-o/work/release-force-*
.aid-o/work/companion/
.aid-o/work/superseded-runs/
.aid-o/work/locks/
.aid-o/work/plan-final/
.aid-o/work/runs/
.aid-o/work/test-audits/
.aid-o/work/worktree-env/
.aid-o/work/roadmap-pages/
.aid-o/work/process-maps/
.aid-o/work/.cache/
.aid-o/work/*.lock
.aid-o/config/*.lock
.aid-o/.lock
.aid-o/**/*.tmp
.aid-o/metrics/
```

**Upgrade note (P074):** `.aid-worktrees/` is new. `plan-start` creates the plan's
execution worktree at `.aid-worktrees/plan-<id>` (a linked git worktree checked out on
`plan/<id>`), and `plan-close` / `plan-rollback` remove it again. It is top-level rather
than under `.aid-o/` on purpose — execution trees and AID state stay separated, so
tearing a worktree down can never touch plan state. Existing projects pick the ignore
line up through the per-line backfill below on their next `/aid-init` run; until they do,
the worktree directory shows up as untracked. Re-running `/aid-init` also refreshes the
git hooks, which matters here: hooks installed before P074 cannot resolve `.aid-o` from
inside a linked worktree, so `plan-start` prints a warning that commits made from the
plan worktree are unguarded until the hooks are re-installed.

**Rules:**
- Per-line backfill (idempotent): for each line in `defaults/.gitignore`, append it
  only if that exact line is not already present in the project `.gitignore`.
  This ensures projects initialized before a given ignore entry existed (e.g.
  `.aid-o/config/queue.yaml`, added in v2.1.1) get the missing line on upgrade,
  instead of the old all-or-nothing skip that left them permanently incomplete.
- Append the `# AID Orchestrator` header only if no AID-managed lines exist yet
- Source of truth is `defaults/.gitignore` — the block quoted above must stay in
  sync with it
- Never overwrite or reorder existing `.gitignore` content

## Auto-Detection Logic

Read project root to detect stack and populate `config/project.yaml`:

| File Found | Detected Stack | test_cmd | lint_cmd | build_cmd |
|-----------|---------------|----------|----------|-----------|
| `package.json` | TypeScript/JavaScript | `npm test` | `npm run lint` | `npm run build` |
| `pyproject.toml` | Python | `pytest` | `ruff check .` | — |
| `Cargo.toml` | Rust | `cargo test` | `cargo clippy` | `cargo build` |
| `go.mod` | Go | `go test ./...` | `golangci-lint run` | `go build ./...` |
| `pom.xml` | Java/Kotlin | `mvn test` | — | `mvn package` |

If multiple detected, list all. Commands are suggestions — PM can override in `project.yaml`.

**A new workspace also gets `versioning.release_exempt_paths` and
`versioning.app_paths` (P089)** — the two lists the release guard decides by,
seeded from the same scan (test directories, the detected docs root, CI config)
and confirmed with the PM. Their meaning and shape are defined once, in
`skills/setup/project-scan.md`; this command only seeds them at creation.
An ALREADY-INITIALISED project gets them from `/aid-setup scan`, never from
here: init creates and migrates, mutation belongs to `/aid-setup`. Both absent
→ the guard keeps today's label behaviour and prints one hint.

### execution.yaml Generation

After auto-detection, generate `.aid-o/config/execution.yaml` from per-stack template fragments under `defaults/execution-stacks/`. Idempotent: existing file is **not** overwritten.

```bash
# Pseudocode
if [[ ! -f .aid-o/config/execution.yaml ]]; then
  source "$AID_PLUGIN_PATH/scripts/lib/aid-init-execution-yaml.sh"
  mapfile -t stacks < <(detect_stacks "$PWD")
  compose_execution_yaml "$PWD" .aid-o/config/execution.yaml "${stacks[@]}"
  log_info "Created .aid-o/config/execution.yaml with stacks: ${stacks[*]:-none}"
fi
```

The composer writes a single `gates:` mapping with one section per detected stack. Each command is annotated with a `# DEPENDENCY:` comment hinting at the runtime tool required (pytest, ruff, mypy, eslint, shellcheck, etc.). Header comment marks the file `# AUTO-GENERATED by aid-init at <ISO timestamp>` — review and customize.

If no stacks are detected, the file is still written with an empty `gates:` mapping and a `# No stacks detected — add gate definitions manually.` comment. PM can hand-author gate sections without re-running `/aid-init`.

No `notifications` block is written: AID's two messages (the agent waits, the plan is delivered) go through the ecosystem's shared `send_alert()` via `lib/aid-alert.sh` and have no switch.

### Existing Project — gate_profiles Upgrade

Non-destructive, PM-confirmed (decision D9). `.aid-o/config/execution.yaml` is **project
configuration**, not global magic re-applied on every plugin update (D9). A project that already has
its own `execution.yaml` — possibly hand-edited by its PM — MUST NEVER have that file silently
rewritten by a later `/aid-init` re-run. Two upgrades exist for an existing file, and both write only
after the PM has seen exactly what changes:

**1. The dead-key upgrade (P097 Step 3).** Earlier composers wrote keys nothing reads any more:
`required_when`, `needs_services`, `services`, `gate_profile_defaults`, `baseline*`,
`runtime_baseline`, `quarantine`, an empty `quick` profile, and the whole `notifications.telegram`
block. The library's `upgrade` removes them, adds
`default_profile` when a profile table exists (the old `gate_profile_defaults.epic` when it names a
declared profile, else `standard`), and adds `when_paths` to the profile named
`full` (the classifier's high-risk pattern list, so every run that resolved `full` before resolves
`full` after). It never touches `gates.<id>.command` or a non-empty `include[]`; a key it does not
know is left in place with a printed note. `/aid-init` runs it on **every** re-run when the file
exists:

```bash
# Pseudocode
upgrade="$AID_PLUGIN_PATH/scripts/lib/aid-init-execution-yaml.sh"
if [[ -f .aid-o/config/execution.yaml ]]; then
  bash "$upgrade" upgrade "$PWD"; rc=$?
  case $rc in
    0) log_info "[EXISTS] execution.yaml — nothing to upgrade" ;;
    3) # the diff and its hash were printed — show them to the PM verbatim, then:
       #   apply:   bash "$upgrade" upgrade "$PWD" --confirm-upgrade sha256:<hash from the output>
       #   decline: nothing is written; /aid-init re-offers next time
       ;;
    2) # a choice the operator must make (no profile named standard → --default-profile <name>),
       # or a file that does not parse — the message names the fix; nothing is written
       ;;
  esac
fi
```

**Report shown to PM** (exit 3): the unified diff the command printed, its `diff_hash:` line, and
the one-line notes under it (what was removed, what was added, a custom key left in place, a profile
table not declared narrowest-first). Then the question: apply this exact diff? The PM answers by
choosing; on yes, `/aid-init` re-runs the same command with `--confirm-upgrade <hash>`. The hash is
bound to the file's current bytes and to the proposed result, so an edit between preview and confirm
makes the hash stale: the command refuses (exit 2), writes nothing, and prints the current diff again.

**1a. The project_tests offer (P110).** When the file has no `project_tests:` key
(`execution_yaml_lacks_project_tests` in `scripts/lib/aid-init-execution-yaml.sh`), `/aid-init`
shows the PM the block `render_project_tests_block --root <project root> <detected stacks>` prints (the globs of the test files the repository actually tracks; none found is said, never proposed) — the test-file globs
of each stack — and appends it only on the PM's yes. Without the key the gate runner refuses
nothing (`declared: false`) and only advises (`project_tests_undeclared`). With it, a change under
those globs needs a gate flagged `runs_project_tests: true` whose command writes
`--evidence-file {evidence_dir}/gates/<gate>.evidence.json`; a fresh `/aid-init` writes both, and
the stack's test gate is wrapped in `aid-run-gates.sh record-tests` (it runs the whole suite and
records the test files it covered). `aid-run-gates.sh --lint-profiles .aid-o/config/execution.yaml`
names every profile without such a gate.

**2. The missing-table upgrade (P061 E1 Step 6).** A file with neither `gate_profile_defaults` nor
`gate_profiles` is offered a `gate_profiles` block appended at the end of the file:

```bash
# Pseudocode
source "$AID_PLUGIN_PATH/scripts/lib/aid-init-execution-yaml.sh"
if [[ -f .aid-o/config/execution.yaml ]] && ! execution_yaml_has_gate_profiles .aid-o/config/execution.yaml; then
  mapfile -t stacks < <(detect_stacks "$PWD")
  proposed_block="$(render_gate_profiles_block "${stacks[@]}")"
  # ... present proposed_block to PM, read Y/N ...
  [[ "$pm_confirmed" == "Y" ]] && append_gate_profiles_block .aid-o/config/execution.yaml "$proposed_block"
fi
```

**Rules (both upgrades):**
- Default on no response: **N** — never silently write. There is no safe default *value* to guess for
  a hand-maintained file.
- The dead-key upgrade edits lines, never reserializes: a `yq` round-trip reflows comments and quoting
  in every real project file, so the write is a line-exact removal and insertion whose only
  differences are the ones in the printed diff. The missing-table upgrade appends and never reads
  what is already there. Either way, every existing `gates:` `command:` value stays byte-identical.
- If a `gate_profiles` table exists but declares no profile named `standard`, the dead-key upgrade
  does not guess a default: it exits 2 naming the declared profiles and asks for
  `--default-profile <name>`.
- The missing-table block uses the **same derivation** the fresh-init composer uses
  (`detect_stacks` + each stack fragment's own gate names, `defaults/execution-stacks/<stack>.yaml`).

**Implementation:** `execution_yaml_upgrade`, `execution_yaml_default_when_paths`,
`execution_yaml_has_gate_profiles`, `render_gate_profiles_block` and `append_gate_profiles_block`
live in `scripts/lib/aid-init-execution-yaml.sh`; `bash …/lib/aid-init-execution-yaml.sh upgrade`
is the same library run as a command. Bats coverage: `scripts/tests/bats/test-aid-init.bats`
(exit codes 3 → 0 with the hash, stale hash, nothing to upgrade, no `standard`, unparseable file;
plus the P061 append cases) and `scripts/tests/bats/test-init-gate-profiles.bats` (the upgrade over
the eight project fixtures under `scripts/tests/fixtures/gates/projects/` changes nothing but the
named keys; the added `when_paths` agree with the old classifier on ten changed-path sets).

### Standards Selection

After auto-detection completes, present the standards profile selection:

```
Standards profile:
  (A) general — Universal development standards (recommended)
  (B) vulcan — Vulcan ecosystem standards (includes general)
  (C) none — No standards enforcement
```

**Rules:**
- Default selection: `general` (option A) if PM does not respond
- `vulcan` inherits all `general` rules + adds ecosystem-specific rules + can override severities
- `none` disables all standards enforcement (no `standards_compliance` gate)
- Selection is stored in `project.yaml` under the `standards` key
- On re-run (`/aid-init` on existing workspace): if `standards` key already exists in `project.yaml`, show current selection and ask "Keep current ({current})? (Y/N)" — only re-prompt if PM says N

**Where the standards map lives (P085).** The same answer carries a second
field, `standards.map_path` — the path to the ecosystem standards map, the page
that says which standard binds which area. Ask for it once, in the same breath
as the profile, and write it next to `standards.active`:

```yaml
standards:
  active: vulcan
  map_path: /opt/eco/docs/docs/ecosystem/specs/standards-map.md
```

Rules:
- Only asked when the profile is NOT `none`; a project with no standards has no map.
- The map is read LIVE and never copied into the project — it changes, and a copy
  is a second map that disagrees with the first.
- The map must carry a `tag_paths` block: the path patterns that say which area
  a file belongs to. AID has no built-in table of its own, so a map without them
  is a broken configuration, not a project without standards, and the lint says
  so. A project keeping its own map copies that block's shape.
- Leave the field out when the project has no map. `aid-plan-lint.sh` then asks
  for no `## Standards` section and records that it did not, so the silence
  does not read as an omission. A path that IS set but unreadable is the
  opposite case: a broken environment, and the lint says so loudly.
- Verify the derivation still agrees with the map:
  `bash "$AID_PLUGIN_PATH/scripts/lib/aid-standards-map.sh" --self-test`

### Whether the UI is responsive

One fact, `ui.responsive`, written into `project.yaml` at init and read by every UI proposal
and, given the project root, by the proposal check (`scripts/lib/aid-ui-proposal.sh`,
`aid_ui_proposal_build` / `aid_ui_proposal_check <proposal.json> <project_root>`): **default `true`** — the PM builds
responsive applications, so a proposal and its verification cover desktop and mobile. A
deliberately desktop-only application sets it to `false` and the mobile obligation lapses. A
project with no UI at all is not asked: no UI steps, no obligation, and the key may be left out
(absent reads as the default). Detection and the omit rule are in
`skills/setup/project-scan.md` §"Project Scan", next to the `documentation.*` facts.

The companion kit (`scripts/aid-companion.sh`, the UI proposals of a brainstorm) needs where the UI
lives and how it starts: show the PM the block `source "$AID_PLUGIN_PATH/scripts/lib/aid-ui-config.sh" &&
aid_ui_config_detect <project root>` prints (`ui.dir`, `ui.components`, `ui.dev_cmd`, `ui.ready_path`,
`ui.api_prefix` — detected from `vite.config.*` / `next.config.*` and the sources; what it cannot find is a
comment, never a guess; `ui.rules[]` (the files with the project's UI rules) and `ui.api_origins[]` (an API
on another origin) are asked for, never detected) and merge it into `project.yaml` only on the PM's yes. A project without UI is
not asked. The block includes `ui.live` (the live preview, the default way the PM sees an existing screen, 3.18.1): the
dev API the app's own proxy forwards to, proposed only when its default address resolves from this host, otherwise a
comment — then ask the PM for the dev API's address, never guess it. **A project that already has `ui.dir` and no
`ui.live`** (an upgrade): propose only that part, `aid_ui_live_detect <project root> <ui.dir>`, merged on the PM's yes;
an app without a dev server (a widget, a build only) gets none.

### What the project has to document with

Detection writes three `documentation.*` facts into `project.yaml` so a plan
does not have to rediscover them every time it is written — it reads the
answer. The keys, how each is detected, and the
omit-don't-empty rule are defined once in `skills/setup/project-scan.md`
§"Project Scan"; ask for them here in the same breath as the standards profile,
and write what that file specifies.



### Vulcan Standards — Ecosystem Docs Integration

When `vulcan` standards are selected, the project CLAUDE.md must reference the authoritative
ecosystem documents. These live in the global docs repo, NOT in the AID plugin — they are the
single source of truth.

**Ownership — `CLAUDE.md`:** `/aid-init` does NOT write `CLAUDE.md`. It records the standards
choice in `project.yaml → standards.active` and stops there. The sole AID writer of `CLAUDE.md` is
`/aid-setup` (module `claude-md` / `skills/setup/claude-md.md`), which owns both the initial
generation and every later update.

**Known gap:** `skills/setup/claude-md.md` does not yet emit an ecosystem-reference block for the
`vulcan` profile. Until it does, the block below is **reference material for that module**, not an
instruction `/aid-init` carries out — a PM on `vulcan` standards adds it by hand or via
`/aid-setup claude-md`.

```markdown
## Ecosystem pravidla (závazná)

Tento projekt je součástí VULCAN ekosystému. Následující dokumenty jsou závazné:

- **Guardrails:** `/opt/eco/docs/docs/ecosystem/guardrails.md`
- **Architektonická rozhodnutí:** `/opt/eco/docs/docs/ecosystem/decisions.md`
- **Infrastruktura:** `/opt/eco/docs/docs/ecosystem/infrastructure.md`
- **MCP Servery:** `/opt/eco/docs/docs/ecosystem/mcp-servers.md`
- **Ecosystem overview:** `/opt/eco/docs/docs/ecosystem/index.md`

Klíčová pravidla:
- G-008: Port rozsahy per-projekt (viz guardrails.md)
- G-009: docker-compose.yml pouze vlastní služby, shared-infra network external
- G-015: Jeden Dockerfile (prod-ready), docker-compose.override.yml pro dev
```

**Agent MUST read the ecosystem documents** during standards-related work (reviewers, planner, gate
evaluation). The guardrails contain 19 rules (G-001 to G-019) covering architecture authority,
language boundaries, integration patterns, deployment, security, and infrastructure.

**Additionally:** VUL-001 to VUL-022 rules from `defaults/standards/vulcan.yaml` apply for code-level standards (Pydantic I/O, tenant isolation, agent patterns). The G-rules are ecosystem/infrastructure level; VUL-rules are code level. Both apply simultaneously.

### project.yaml template

```yaml
# Auto-detected by /aid-init — edit freely
project_name: "{directory name}"
languages: ["{detected}"]
test_cmd: "{detected or null}"
lint_cmd: "{detected or null}"
build_cmd: "{detected or null}"
initialized_at: "{ISO 8601}"

ui:
  responsive: true             # P087 — desktop AND mobile are owed by every UI proposal/check; false = desktop only

# The backlog's shape: with `standard`, plan-close refuses a backlog.md out of the shape in skills/memory.md
backlog:
  format: standard
  # owner: Jana                # the owner's name, accepted in an item's `pro:` beside `majitel`

# Standards profile — selected during /aid-init
standards:
  active: general              # general | vulcan | none
  selected_at: "{ISO 8601}"
  overrides:
    disabled_rules: []         # e.g., ["GEN-007", "VUL-013"]
    severity_overrides: {}     # e.g., { "GEN-003": "low" }
```

**Ownership — `project.yaml`:** created here from auto-detection; subsequent changes are owned by
`/aid-setup` (module `scan` / `skills/setup/project-scan.md`) — `/aid-init` re-runs never rewrite
it (the one addition: the `backlog:` key, when init creates the missing `backlog.md`, see its template). That module has ONE delegated writer: `agents/project-scanner.md`, which writes `project.yaml`
in Quick Scan (Mode A, triggered by `/aid-setup`) and extends it in Deep Analysis (Mode B,
Orchestrator-triggered post-milestone). Mode B is delegated writing under the same setup ownership,
not a third independent owner: it may only extend the profile's auto-detected sections. The
authoritative merge rule is `skills/setup/project-scan.md` — **merge, never overwrite PM-added
custom fields**; the scanner's own "each scan overwrites the previous" line describes replacement of
the *auto-detected* sections only, and `skills/memory.md`'s "NEVER write to project.yaml" is a rule
for **memory agents**, which are not the scanner in Mode A/B. Nothing else writes this file.

### permissions.yaml template

```yaml
# AID permissions — controls autonomous behavior
active_preset: autonomous # preset catalog: defaults/policies/permissions.yaml
autonomous_mode: false    # set true to enable /aid-run --auto
auto_commit: false        # set true to allow auto-commits
auto_push: false          # set true to allow auto-push (requires auto_commit)
```

`active_preset` is seeded because `/aid-setup`'s first menu read expects it; without the key a
fresh workspace made setup fall back before it could show anything.

**The seeded preset NAME is not the preset APPLIED, and that is deliberate.** The `autonomous`
preset as described in `defaults/policies/permissions.yaml` and in `/aid-help` carries
`auto_commit: true`; this template seeds `false` for all three switches. Init records which
preset a workspace is heading for; it does not turn autonomy on behind the PM's back. The
switches become the preset's values when the PM applies it through
`/aid-setup permissions` — which is the same "init creates, setup configures" boundary the rest
of this document draws, applied to values rather than files. Seeding the name without this
sentence would have created a fresh contradiction between the template and three surfaces that
describe the preset.

**How the pair is displayed — two cases, two strings, used verbatim by `/aid-init`,
`skills/setup/permissions.md` and `scripts/aid-config-summary.sh`. No third phrasing anywhere,
because `active_preset: autonomous` next to `autonomous_mode: false` is contradictory on its
face and needs one honest rendering rather than three improvised ones.**

- Key present: `<preset> (preset) — autonomous_mode: <value>` — a fresh workspace therefore
  reads `autonomous (preset) — autonomous_mode: false`.
- Key absent (a workspace created before this key existed):
  `autonomous (implicit — key missing, will be written on first change)`.

**Ownership — `permissions.yaml`:** created here from the template; subsequent changes are owned
by `/aid-setup` (module `permissions`) — `/aid-init` re-runs never rewrite it, including a file a
PM hand-edited.

### active.md template

Since P074 Step 6 `work/active.md` is a **generated index**, not a narrative
file: `lib/aid-active-index.sh` re-renders it from `work/plan-state/*/plan-state.yaml`
and `work/active-runs.json` at four lifecycle boundaries (init, done-advance,
plan-close, plan-rollback). Agents READ it for orientation and never write it;
per-stream detail lives in plan-state.

```markdown
<!-- generated by aid-active-index.sh — do not hand-edit; details live in .aid-o/work/plan-state/ -->
# Active Streams

_No active streams_
```

**Upgrading an existing project:** a project whose `work/active.md` is the old
hand-written narrative keeps that file untouched at init — but the FIRST
lifecycle boundary after the upgrade re-renders it as the index. The previous
content is preserved once as `work/active.md.pre-index` at that first overwrite,
so nothing is lost. Tell the PM this when upgrading a workspace that carries
hand-written progress notes.

### backlog.md template

```markdown
# Backlog

## Chci přidat

## K opravě

## Hotové
```

The headings are Czech in every project: they are the format, not a translation. The shape of an item is
in `skills/memory.md`, "Backlog". The file and the setting `backlog.format: standard` in `project.yaml`
belong together: when init creates a missing `backlog.md` beside an existing `project.yaml` without a
`backlog:` key, append the key too. An existing `backlog.md` is never rewritten, and a project whose file
is not converted does not get the key.

## Plugin Discovery

After workspace creation, discover and cache the plugin installation path:

1. Glob: `~/.claude/plugins/**/aid-orchestrator/scripts/aid-fsm.sh`
2. Extract plugin root: parent of `scripts/` directory
3. Determine `dispatch_mode`:
   - **Re-run with existing `plugin.yaml`:** PRESERVE the current `dispatch_mode` value — it is a
     deliberate project-policy choice and must never be silently overwritten. Refresh only
     `plugin_path` + `discovered_at`.
   - **Fresh init (no `plugin.yaml` yet):** present the Dispatch Mode Selection prompt below.
4. Write to `.aid-o/config/plugin.yaml`:
   ```yaml
   plugin_path: "{resolved absolute path}"
   discovered_at: "{ISO 8601}"
   dispatch_mode: {selected or preserved}  # agent_tool | subagent | inline
   ```
5. If glob returns multiple matches → use first, warn PM
6. If glob returns nothing → warn: "Plugin scripts not found. `/aid-run` may not work."

`plugin_path` + `discovered_at` are refreshed on every `/aid-init` (the path may change after a
plugin update). `dispatch_mode` is **preserved** across re-runs once set — only the fresh-init
prompt or a manual edit changes it. (Before v2.33.0 the whole file was overwritten, silently
resetting a manual `inline`/`subagent` choice back to `agent_tool` on every re-init — the
misconfiguration class behind P043/P044 provenance false-blocks.)

**Ownership — `plugin.yaml` has a SECOND writer, and it is not `/aid-setup`.** `/aid-run`'s
PRE-FLIGHT rewrites `plugin_path` when it finds the recorded path stale or missing
(`commands/aid-run.md`, PRE-FLIGHT step 3). That is deliberate self-repair, not drift: a plugin
update moves the path, and a run that refused to fix it would simply fail. So the rule for this
file is narrower than "init creates, setup configures" — **`/aid-init` and `/aid-run` both write
`plugin_path`/`discovered_at`; nobody but the fresh-init prompt or a human writes
`dispatch_mode`.** Stated here because an undeclared second writer is exactly what this
document is being corrected to stop hiding.

### Dispatch Mode Selection

On fresh init (no existing `plugin.yaml`), ask the PM:

```
Dispatch mode — how does the orchestrator run verifiers/implementers?
  (A) agent_tool — dispatch via the CC Agent tool (subagents). Recommended default.
  (B) inline     — no subagents; the orchestrator does verification itself in the main
                   context (provenance = main-context@<git-sha>). For no-subagent projects.
  (C) subagent   — subagents via an FSM-aware dispatcher emitting timeline events (advanced).
```

- Default `agent_tool` (option A) if PM does not respond.
- Store the choice in `plugin.yaml → dispatch_mode`.
- On re-run: do NOT re-prompt — preserve the existing value (step 3). To change it later, edit
  `plugin.yaml` directly or delete the `dispatch_mode` line and re-run `/aid-init`.

### Dispatch Mode Configuration

`.aid-o/config/plugin.yaml` field `dispatch_mode` controls verifier dispatch enforcement:

- `agent_tool` (default since v2.29.1, P043) — orchestrator dispatches verifiers via the
  CC Agent tool. Since P094 the reviewers of every checkpoint are dispatched the same
  way and their answers are bound to a dispatch bracket the controller records with
  `aid-emit-dispatch.sh` around each Agent call (`scripts/lib/aid-review-adapter-claude.md`);
  the old `verifier_provenance` compliance check and its `agent_tool` sentinel are gone.
- `subagent` — only for projects with an FSM-aware dispatcher that emits
  `verifier_dispatch_start`/`verifier_dispatch_complete` timeline events
  (`aid-emit-dispatch.sh`) itself.
- `inline` — for projects with no-subagent policy (e.g., WAN). LLM writes
  verifier-output-*.md directly in main context with _generated_by format
  `main-context@<git-HEAD-sha>`; compliance check validates format + verifies SHA
  exists in repository.

Default agent_tool for new projects, chosen via the Dispatch Mode Selection prompt above and preserved across re-runs. No-subagent projects (e.g. WAN) pick `inline`.

## Memory Deep Scan (automatic)

After plugin discovery, automatically detect and initialize agent memory:

1. **Check Qdrant availability** — attempt `mcp__qdrant-brain__qdrant-find` with test query
2. **If available:**
   a. Set `memory.enabled: true` in `config/integrations.yaml` (if not already)
   b. **ALWAYS ask PM:**
      ```
      Memory Deep Scan
      ====================================
      Qdrant: ✓ available (shared-brain)
      {IF entries exist: "Existing entries: {N} (note: these may be high-level decisions, not code-level patterns)"}
      {IF no entries: "No project entries found"}

      Run deep codebase scan? (10 categories, ~15-30 min)
      This creates code-level entries: components, API patterns, DB models, test conventions.

        (Y) Run scan — recommended for first time or after major changes
        (N) Skip — use existing entries only
      ```
   c. **If PM says Y:** Dispatch Scanner agent in **full scan mode** (Mode C from `agents/project-scanner.md`)
   d. Scanner produces entries per 10-category checklist with `[{project_name}]` prefix
   e. Controller validates entry quality (see `skills/memory-mcp.md` quality rules)
   f. Controller writes entries to Qdrant via `mcp__qdrant-brain__qdrant-store`
   g. **Report:** "Memory scan complete: {N} entries stored across {M} categories"
   h. **If PM says N:** Skip scan, keep existing entries
3. **If Qdrant unavailable:** warn "Qdrant not available — memory disabled. Configure Qdrant MCP and re-run `/aid-init` to enable."

**Ownership — `integrations.yaml`:** `/aid-init` writes exactly one key at creation
(`memory.enabled: true`, step 2a) and nothing else, ever. Every later enable/disable and every
other integration is owned by `/aid-setup` (module `integrations`) — `/aid-init` re-runs never
rewrite the file, so a PM who disabled memory in setup does not get it re-enabled by re-running
init.

## Git Hook Installation

After workspace creation (and on every re-run), install or update both git hooks:

### pre-commit (FSM guard)

1. **Source template:** `{plugin_path}/defaults/hooks/pre-commit`
2. **Target:** `.git/hooks/pre-commit`
3. **Logic:**
   - If target does NOT exist → copy template, `chmod +x`
   - If target exists AND contains `AID-ORCHESTRATOR-HOOK-START` → replace block between START/END markers with new version (upgrade)
   - If target exists WITHOUT marker → **REPLACE** the file with the template (do NOT append).
     The template ends with `exit 0` (unconditional pass on non-guarded contexts); appending the
     marker block *after* an existing hook's `exit 0` would make it dead code that never runs — the
     scope/branch guard would silently never fire. When no marker block is present, treat the existing
     hook as non-AID and overwrite it with the template (back it up first if the project asks). Only the
     marker-present path is an in-place block upgrade.
   - **Then ensure the shebang (every path):** if line 1 of the target is not `#!`,
     prepend `#!/usr/bin/env bash` as line 1. The marker block lives *below* the shebang,
     so the upgrade path above does not restore it on its own — this retrofits hooks
     installed before the shebang existed. Without it git runs the hook under `/bin/sh`
     (dash on Debian), which fails on the hook's bash syntax (`[[ ]]`, `< <(find …)`) and
     blocks every commit, forcing `--no-verify`.
4. **Skip if** `.git/` directory does not exist (not a git repo)

```
Hook installation:
  [INSTALLED] .git/hooks/pre-commit — AID FSM guard (new)
  [UPGRADED]  .git/hooks/pre-commit — AID FSM guard (updated block)
  [REPLACED]  .git/hooks/pre-commit — AID FSM guard (non-AID hook overwritten)
  [SKIPPED]   No .git/ directory found
```

**What the hook does (P060 D7):** Fires on **all** branches — including `main`. It discovers the
active run by scanning state files filtered to guard-active states (`EXECUTE`, `GATES`, `DONE`),
matches by branch, and enforces that staged files stay within the state-appropriate scope:

- **EXECUTE** → the current step's `allowed_paths` (from `plan.json`) ∪ the run's evidence dir.
- **GATES** → the union of ALL steps' `allowed_paths` ∪ evidence dir (gate-fix reaches wider).
- **DONE/review** → union of ALL steps' `allowed_paths` ∪ evidence dir (the fix of an
  EPIC review finding legitimately touches step files).
- **DONE/release** → a version whitelist derived at runtime from `project.yaml` `versioning`
  (`source` + `files[].path`) ∪ both CHANGELOGs ∪ evidence dir.

**`main`-guard is NEW template behavior.** Previously "all other branches pass unconditionally";
now a rogue commit on `main` while a run is mid-`EXECUTE`/`GATES` is **blocked** (OBS-20260709-04).
Since P074, `main`-fallback governance reads the **multi-run active-runs map**
(`.aid-o/work/active-runs.json`, a JSON object keyed by `epic_id`, maintained by `aid-fsm.sh`:
`init` upserts an entry per run, `done-advance`/`plan-close` remove their own, and
`aid-fsm.sh active-runs prune` sweeps entries whose state file is gone or terminal). The commit
is blocked when **any** entry with `governs_main: true` references a run whose live state is
`EXECUTE`/`GATES` — two concurrent runs are both visible, unlike the pre-P074 single-slot
`active-run-pointer.json`, which the next run's `init` overwrote (run B's init hid run A from
the guard). The legacy pointer file is still read as a fallback when the map is absent
(tolerated read-only for one release); an unparseable map — including a zero-byte truncated
file — warns, tries the legacy pointer, then fails open — never a false block. An absent map
or a parseable empty map (`{}`) means "no active runs".
`main` is NOT blocked during `DONE/review` (OBS-20260702-06 — the run is still *discovered* on `main`,
it is just not *blocked* there). Commits made with `--no-verify` bypass this hook, but the
controller-side companion in `aid-fsm.sh` re-checks the same scope at each step boundary and emits a
`commit_scope_violation` telemetry event that cannot be evaded. **Fail-open:** absent tooling
(`jq`/`yq`) or unreadable config warns, passes, and emits a `commit_guard_disclosure` event rather
than hard-blocking.

**Worktree-safe since P074:** the template resolves the `.aid-o` state root inline via
`git rev-parse --git-common-dir` (falling back to `$PWD` on old git), so the guard genuinely
fires from linked `git worktree` checkouts — pre-P074 templates read `.aid-o` relative to
`$PWD` and silently no-opped there. **Upgrade note for existing projects:** hook installation
is a template copy, so projects initialized with an older plugin version keep the
worktree-blind hook until they re-run `/aid-init` (the marker-block upgrade path above
picks up the new template automatically). Re-run `/aid-init` after upgrading the plugin,
especially before using worktree-based execution.

### pre-push (version bump check)

1. **Source template:** `{plugin_path}/defaults/hooks/pre-push`
2. **Target:** `.git/hooks/pre-push`
3. **Logic:** Same copy/append/upgrade flow as pre-commit, but matched on pre-push's OWN marker `AID-ORCHESTRATOR-PREPUSH-START` (NOT the pre-commit `AID-ORCHESTRATOR-HOOK-START`) — idempotency depends on using the correct marker.

**What the hook does (P089):** it blocks a push whose range touches anything
outside `versioning.release_exempt_paths` without a release, and it decides that
from the FILES the commits changed — not from the labels on their subjects. Both
directions of the old behaviour are gone: `fix(tests):` over test files alone no
longer blocks, and `chore:` over application code no longer passes. The refusal
names the commits that caused it. Three ways past it: release
(`aid-release.sh auto`), exempt one commit deliberately with a
`No-Release: <reason>` footer that stays in the history, or `git push --no-verify`.
`plan/*` and `task/*` refs stay exempt (P068), and every pushed ref is judged
on its own.

The decision lives in `scripts/lib/aid-release-scope.sh`; the hook carries a
**verbatim copy** of it between `AID-RELEASE-SCOPE-PORTABLE-START/END`, because
a hook running in the consumer's repository cannot source the plugin cache. The
copy is byte-compared against the library by
`scripts/tests/bats/test-release-scope.bats` — two copies of a decision are how
two answers start.

**A project with no `versioning.release_exempt_paths` keeps the old label
behaviour** and gets one hint line. Fill the lists in with `/aid-setup scan`.

**Worktree note (P074, revised by P089):** the hook now DOES read one `.aid-o`
path — `config/project.yaml` — so it resolves the state root first, with the
same tiny copy of the resolver `pre-commit` carries. `--show-toplevel` alone
would find no config from a linked worktree and the guard would quietly drop to
the old label branch there; the object store is shared, so judging the pushed
sha against the primary root is correct.
The same `/aid-init` re-run upgrade note as pre-commit applies.

## Config Defaults Installation

After workspace creation (and on every re-run), copy project-level config defaults from the plugin into `.aid-o/config/`. **Idempotent: existing target files are NEVER overwritten** — PM customizations are preserved across plugin upgrades.

### check-severity.yaml — severity registry

1. **Source template:** `{plugin_path}/defaults/check-severity.yaml`
2. **Target:** `.aid-o/config/check-severity.yaml`
3. **Logic:**
   - If target does NOT exist → copy template
   - If target exists → **skip** (do not overwrite; PM may have promoted/demoted checks)

**Ownership — this file also has a second writer, and again it is not `/aid-setup`.**
`aid-fsm.sh promote-check` edits it in place with `yq -i` to promote or demote a check's
severity. That is the mechanism the "PM may have promoted/demoted checks" line above is
already talking about, so the two are consistent — but the writer was never named. Rule:
**`/aid-init` creates it once and never overwrites it; `aid-fsm.sh promote-check` is the
sanctioned mutator; `/aid-setup` does not touch it at all.**

### orchestration.yaml — the project's step cap

The PM's cap on steps of one wave running at once lives in the project (P099), so `/aid-setup
parallel` has one place to change it:

```bash
f=.aid-o/config/orchestration.yaml
[[ -f "$f" ]] || printf 'dispatch:\n  max_parallel: 3\n' > "$f"
[[ "$(yq -r '.dispatch.max_parallel // ""' "$f")" != "" ]] || yq -i '.dispatch.max_parallel = 3' "$f"   # upgrade: add, never change
```

```
Config defaults installation:
  [INSTALLED] .aid-o/config/check-severity.yaml — severity registry (new)
  [EXISTS]    .aid-o/config/check-severity.yaml — keeping existing (PM customizations preserved)
```

**What the registry does:** Maps each compliance check to either `severity: blocking` (cmd_done_advance refuses to advance review→release without `--force`) or `severity: advisory` (logged in `compliance.json failures[]` but does not block). See `skills/pipeline.md` §7 and `docs/plans/AID-v3-principles.md` §1 for the tiered-severity rationale.

## Lazy-Created (NOT at init time)

These files/dirs are created on first use of the feature that needs them:

| File | Created by | Trigger |
|------|-----------|---------|
| `config/policies/review-checkpoints.yaml` | `/aid-run` | First review checkpoint dispatch |

`config/execution.yaml` is deliberately NOT in this table — it is part of the base manifest and is
written eagerly at init (see "execution.yaml Generation"). `aid-fsm.sh init` recreates it only as
auto-recovery for a workspace where it went missing; that is a repair path, not lazy creation.

## Idempotency

Safe to run multiple times:

- **Existing config files** → NOT overwritten (show diff proposal if defaults changed)
- **Existing work files** → NOT overwritten by init itself. One documented
  exception owned by the lifecycle, not by init: `work/active.md` is a
  generated index since P074 Step 6 — the first lifecycle boundary after an
  upgrade re-renders it, preserving the old content once as
  `work/active.md.pre-index`.
- **New v2 dirs** → created if missing
- **Re-detection** → re-scans stack, shows proposed changes, asks PM before overwriting
- **Existing `execution.yaml` upgrades (P061 D9, P097)** → the one narrow exception to
  "not overwritten": `/aid-init` offers the hash-confirmed dead-key upgrade, and — when the file
  lacks a `gate_profiles` table — the appended block, each only after the PM has seen the exact
  diff — see "Existing Project — gate_profiles Upgrade" above. Every hand-edited `command:` value
  is preserved untouched.

**Mechanical anchor:** `scripts/tests/test-init-idempotency.sh` pins the *scripted substrate* of
this contract — the base manifest above, a byte-identical re-run, the never-overwritten existing
`execution.yaml`, the append-only `.gitignore` backfill and the declined `gate_profiles` upgrade —
while deliberately **not** claiming to cover the steps this document performs as prose rather than
through a shipped library (hook installation is the concrete case at this HEAD), a boundary the
harness states in its own header.

```
/aid-init on existing workspace:
  [EXISTS] config/project.yaml — keeping existing
  [EXISTS] config/permissions.yaml — keeping existing
  [EXISTS] work/active.md — keeping existing (never overwrite)
  [CREATED] work/evidence/ — new directory
  Summary: 1 created, 4 already existed
```

## Upgrade (v1 → v2)

When `--upgrade` is passed or v1 structure detected (`.aid-o/04-engine/` exists):

### Path Migration

| v1 Path | v2 Path |
|---------|---------|
| `.aid-o/01-plans/` | `.aid-o/plans/` |
| `.aid-o/02-epics/` | `.aid-o/tasks/` |
| `.aid-o/03-config/` | `.aid-o/config/` |
| `.aid-o/04-engine/memory/` | `.aid-o/work/` |
| `.aid-o/04-engine/evidence/` | `.aid-o/work/evidence/` |
| `.aid-o/04-engine/epic-queue.yaml` | — (the queue was removed in 3.0.0) |
| `plan_progress.json` | `fsm-state.yaml` |
| `stage_log.jsonl` | `timeline.jsonl` |

### Upgrade Flow

1. Detect v1 structure (presence of `04-engine/`, `03-config/`, `02-epics/`)
2. Show migration plan to PM:
   ```
   v1 → v2 Migration Plan
   ====================================
   Move: .aid-o/01-plans/ → .aid-o/plans/
   Move: .aid-o/02-epics/ → .aid-o/tasks/
   Move: .aid-o/03-config/ → .aid-o/config/
   Move: .aid-o/04-engine/memory/ → .aid-o/work/
   Move: .aid-o/04-engine/evidence/ → .aid-o/work/evidence/
   Rename: config/project-profile.yaml → config/project.yaml (if exists)

   Proceed? (Y/N)
   ```
3. On PM approval → execute moves
4. Rename known v1 files inside moved directories:
   - `config/project-profile.yaml` → `config/project.yaml`
   - `plan_progress.json` → `fsm-state.yaml` (inside each evidence run dir)
   - `stage_log.jsonl` → `timeline.jsonl` (inside each evidence run dir)
5. Remove empty v1 directories
6. Run fresh-init logic (idempotent) — create any missing v2 template files:
   - `config/permissions.yaml`, `work/active.md` (generated-index stub), `work/backlog.md`, etc.
   - Existing files are never overwritten

## Reference Files

- `skills/pipeline.md` — workspace structure reference
- `commands/aid-do.md` — uses `work/quick/` (lazy-created at init)
- `commands/aid-run.md` — uses `config/execution.yaml` (base manifest, written at init)
- `commands/aid-status.md` — reads `work/plan-state/` and `work/active-runs.json` (written at run time)
- `commands/aid-setup.md` — owns every later change to the files init creates
- `lib/aid-roots.sh` — state-root resolution (primary checkout, never a linked worktree)

## Important

- **Idempotent** — safe to run repeatedly, never destroys existing data
- **Base manifest** — see "Files Created" above for the single authoritative count
- **Init creates, setup mutates** — `/aid-init` writes initial content and owns upgrades;
  `/aid-setup` owns every later change to `permissions.yaml`, `project.yaml`,
  `integrations.yaml` and `CLAUDE.md`
- **Lazy creation** — advanced config created on first use, not at init
- **Auto-detect stack** — reads project root files to suggest test/lint/build commands
- **Upgrade path** — `--upgrade` migrates v1 paths to v2 with PM confirmation
- **gate_profiles upgrade for existing execution.yaml (D9)** — additive-only, PM-confirmed;
  never rewrites hand-edited gate `command:` values — see "Existing Project — gate_profiles
  Upgrade" above
- If `$ARGUMENTS` is empty → auto-detect mode (fresh init or upgrade)
- **Standards** — selection stored in `project.yaml → standards.active`. Override individual rules via `standards.overrides.disabled_rules[]` or `standards.overrides.severity_overrides`
- **After init** → print the configuration summary (see "Closing output" below), then suggest:
  "Next step: Run `/aid-setup` to configure permissions, integrations, and generate CLAUDE.md."

## Closing output

The LAST thing `/aid-init` does — after every file, hook and config-default step above — is run

```
{plugin_path}/scripts/aid-config-summary.sh
```

and present its output **verbatim**, unedited and unsummarized, followed by the next-step
suggestion. Do not describe the resulting configuration in your own words: the script is the one
place that renders it, and `/aid-setup` opens with the same block, so a PM sees the same eight
lines from both commands.

The script is read-only (it never writes, and a missing workspace is a report line rather than an
error), so it is safe to run at the end of a fresh init, an idempotent re-run, or an upgrade.
Exit codes: `0` rendered, `2` usage, `3` state root unresolvable (not a git repository — surface
its stderr as-is and skip the block; the rest of init's report still stands).

## Plan mode

A plan declares its release model in its committed lifecycle manifest
(`.aid-lifecycle/manifests/<plan_id>.yaml`, key `mode`). Under `plan_branch` an
EPIC merges into the plan branch and only the plan releases, once, at the
plan-final boundary; under `legacy_epic_release_mode` each EPIC releases as
before. New plans default to `plan_branch` when the project declares a
`gate_profiles` table, and otherwise fall back to legacy with a logged
`plan_branch_unavailable: no_gate_profiles`. Fast Mode (`/aid-do`) neither
creates nor releases a plan branch. Reinstall the Git hooks after upgrading
(`/aid-init`) so the commit-scope and pre-push guards match the new model.


**Last Updated:** 2026-12-26
