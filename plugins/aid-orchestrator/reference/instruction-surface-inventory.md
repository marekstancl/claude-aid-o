# Agent-facing instruction surface inventory

**P068 Step 10 / E-068-2_2 Step 4.** Every surface an agent actually reads or
acts on, with an explicit disposition. A surface with no disposition fails
`scripts/tests/test-instruction-sweep.sh` with exit 2 — the check refuses to
treat "not listed" as "fine", because that is how a new command quietly ships
with obsolete lifecycle instructions.

This file lives under `plugins/aid-orchestrator/reference/` rather than any
`docs`-named directory: `.gitignore` carries an unanchored `docs/`, which would
match `plugins/aid-orchestrator/docs/` too, and a check cannot depend on a file
that is absent from a clean checkout.

## Dispositions

| Value | Meaning |
|-------|---------|
| `update` | Contained lifecycle instructions that assumed the per-EPIC release; revised to fork on mode. |
| `verified` | Read in full; either contains no lifecycle instruction, or its lifecycle references are already mode-correct. |
| `no-scope` | Not an instruction surface — history, or a document an agent does not act on. |

## Commands

| Surface | Disposition | Note |
|---------|-------------|------|
| `commands/aid-run.md` | `update` | PM options now fork on mode; the pre-merge review note states Curator/Auditor are plan-final roles under `plan_branch`. P094: the section "Step review (CP2) and EPIC review (CP3)" (adapter quoted between `adapter:begin`/`adapter:end`) replaced the CP2/CP3 items of the EXECUTE list, the E7 fix loop and every `verifier-output-*` passage. P111: PRE-FLIGHT branches on the argument — `/aid-run P<NNN>` = `aid-plan-fsm.sh plan-run` (the direct run: one run on `plan/<id>`, `aid-fsm.sh init --direct`, `done-advance review release --direct` → `epic-complete --direct`), `repo_roots` (foreign worktrees, `foreign_repo_undeclared`, `foreign_branch_unverified`), the cancellation (`aid-fsm.sh abandon`, `run_abandoned`); `/aid-run E-…` is the old path until P114. P112: `plan-run --restart --reason`, the foreign worktree read by the review packets and the measurer, the hook's map-only run, and the delegation (`standing --delegate`, `delegate --pending`/`--fingerprint`/`--verdict`, bracket `adjudicator-delegated-<fp16>`). P114 (3.0.0): only the direct run — PRE-FLIGHT is `plan-run`; the EPIC pipeline, the queue, task branches and the EPIC review (CP3) are gone; an EPIC id is refused `epic_path_removed`. |
| `commands/aid-plan.md` | `update` | States the plan-mode declaration and the plan-final boundary where it describes plan lifecycle. P111: a reviewed plan ends "ready to run: `/aid-run P<NNN>`"; Generate EPIC is the old path until P114. P114: the Generate EPIC mode is gone; a reviewed plan ends "ready to run: `/aid-run P<NNN>`". |
| `commands/aid-init.md` | `update` | Documents the lifecycle `mode` field and the hook reinstall requirement. |
| `commands/aid-status.md` | `update` | Surfaces plan state, mode and candidate SHA alongside EPIC state. P111: a direct run renders `běh 1/1 (přímý)`; abandoned runs and their queue entries are not shown. P114: no queue rows, queue summary or queue subcommands. |
| `commands/aid-do.md` | `update` | States that Fast Mode neither creates nor releases a plan branch. P094: "Review Check (CP6)" runs the step check and the reviewer round under `evidence/do/<id>/cp6/`, advisory. |
| `commands/aid-verify-plan.md` | `verified` | CP1 is a plan-level review already; no per-EPIC release instruction. |
| `commands/aid-verify-implementation.md` | `verified` | Reviews an implementation, not a release cadence. |
| `commands/aid-help.md` | `verified` | Routes to other surfaces; carries no lifecycle instruction of its own. P114: EPIC and queue topics removed; `generation` explains `plan-run`. |
| `commands/aid-setup.md` | `verified` | Configuration; no release cadence. |
| `commands/aid-stop.md` | `verified` | Emergency stop; no release cadence. P114: the queue edge case is gone. |
| `commands/aid-ui.md` | `no-scope` | P101. Runs outside the FSM (no AID run, no release); routes to `skills/ui-design/SKILL.md`. |
| `commands/aid-map.md` | `no-scope` | 3.15.0. Runs outside the FSM (no AID run, no release); routes to `skills/process-maps/SKILL.md`. |

## Skills

| Surface | Disposition | Note |
|---------|-------------|------|
| `skills/pipeline.md` | `update` | Defines both modes. The legacy ritual now opens by stating it is not the default. P094: "Review Checkpoint CP2", "Integration Review CP3", the subagent half of "Dispatch Protocol", "Invalidation-Map Post-Fix Hook", "Pre-Filter Stage" and "Trivial Skip Rule" are gone; each is a pointer to the run command's section, the anti-fabrication rule stays as three lines. P114: §2 is `plan-run`; §7 is the direct run's DONE; §12 (queue) and the EPIC review (CP3) are removed. |
| `skills/agent-protocol.md` | `update` | Carries the agent handoff contract with all five boundary messages. P114: the run works on `plan/<id>`; the handoff contract speaks of a step. |
| `skills/role-cards.md` | `update` | Auditor, Curator, Simplifier and Reporter cards state the plan-final boundary. P114: commits on `plan/<id>`; the release role defers to the close. |
| `skills/review-checkpoint-contracts.md` | `update` | Records that CP3 stays per EPIC while the specialist stack moves to plan-final. P114: CP3 removed; CP2, CP6 and CP7 remain. |
| `skills/plan-review-roles.md` | `no-scope` | Plan review roles and evidence rule (P093); says nothing about the plan lifecycle. |
| `skills/step-review-roles.md` | `no-scope` | Step, EPIC and fast-mode reviewer roles (P094); says nothing about the plan lifecycle. P114: the three EPIC roles removed; the whole-plan generalist reads across steps. |
| `skills/run-management.md` | `update` | `active.md` guidance made mode-aware. P114: no Epic runs; a plan's run is `E-<nnn>-1_1`. |
| `skills/plan-writing.md` | `update` | Documentation-step rule and lifecycle references made mode-aware. P114: EPIC markers are ignored (advisory); the handoff offers `/aid-run P<NNN>`. |
| `skills/planner.md` | `verified` | Plans work; does not instruct on release cadence. P114: rewritten — plan.json is built by `plan-run` from the plan, no EPIC stage. |
| `skills/brainstorming.md` | `verified` | Pre-plan activity. P109: RULE 1b — the brief file is written at Step 8 and survives the interim. |
| `skills/critic.md` | `verified` | P107/P109: the critic's role; mandatory before CP1, read from the brief file at the plan moment; no release cadence. |
| `defaults/templates/zadani.md` | `verified` | P109: the brief file template `/aid-plan` copies; six sections and AC points; no lifecycle instruction. |
| `evidence/<plan>/critic/<moment>/prompt.md`, `prompt-codex.md` | `verified` | P109: rendered by `lib/aid-critic.sh` (Claude writes the file; Codex prints and writes nothing); no lifecycle instruction. |
| `skills/memory.md`, `skills/memory-mcp.md` | `verified` | Memory protocol; no lifecycle instruction. |
| `skills/skill-writing.md`, `skills/command-writing.md` | `verified` | Authoring standards; no lifecycle instruction. |
| `skills/communication.md` | `verified` | P080. Card shapes and the publish-before-present clause; says nothing about release cadence, so neither mode changes what it instructs. |
| `skills/ui-design/SKILL.md` | `no-scope` | P101. `/aid-ui` design steps outside the FSM; its step files under `skills/ui-design/steps/` carry no lifecycle instruction either. |

## Agents

| Surface | Disposition | Note |
|---------|-------------|------|
| `agents/implementer.md` | `verified` | Implements a step; no release cadence. |
| `agents/implementer-light.md` | `verified` | P099: the implementer at `effort: low` for roles whose card says so; same protocol, no release cadence. |
| `agents/reviewer-light.md` | `verified` | P099: a review-round reviewer at `effort: low`; reads its prompt file, writes its answer, no lifecycle instruction. |
| `agents/gate-fixer.md` | `verified` | Fixes gate failures; no release cadence. P094/P099: `model: opus`, `effort: low`; `verifier_review` is CP4 only; the invalidation-map note is gone. |
| `agents/project-scanner.md` | `verified` | Scans a project; no lifecycle instruction. |

## Not instruction surfaces

| Surface | Disposition | Note |
|---------|-------------|------|
| `CHANGELOG.md` | `no-scope` | History. Rewriting it to match current behaviour would destroy the audit trail. |
| `README.md`, `plugins/aid-orchestrator/README.md` | `update` | Human-facing, but they describe the lifecycle, so they are kept correct. |
| `defaults/enforcement-registry.yaml` | `no-scope` | Records enforcements, including superseded ones, by design. |
| `scripts/lib/aid-zadani.sh`, `scripts/lib/aid-verification-pattern.sh` | `no-scope` | P109: code — the brief reader and the one criterion parser/validator; agents act on the lint's messages, not on these files. |
| `scripts/aid-plan-diff.sh` (`--step`, `--plan-json`, `--isolated`, `--cwd`), `scripts/aid-fsm.sh increment-step` (`--defer-criterion`, `--finding-card`), `scripts/aid-run-gates.sh` (`--lint-profiles`, `record-tests`), `scripts/tests/run-all-tests.sh --evidence-file` | `verified` | P110: new options; every refusal they print carries `next:` and a row of `skills/pipeline.md` §When AID refuses (drift test in `test-review-round-fsm.bats`). |
| `defaults/policies/review-checkpoints.yaml` (`full_when`, `second_round_when: open_finding_and_fix`; `cp3_integration_review` and `epic_review` are legacy keys since 3.0.0), `defaults/execution.yaml` (`verification_env`, `project_tests`, `runs_project_tests`), `verification_pattern` `timeout:`, `plan.json` `plan_step` | `verified` | P110: new keys, each documented where it is read (the policy and template comments, `commands/aid-run.md`, `skills/plan-writing.md` #20b3/#20b4, `plan.schema.json`). |
| `scripts/tests/lib/aid-test-plan-fixture.sh` (`aid_fixture_write_brief`, `aid_fixture_seed_critic_check`) | `no-scope` | P109: test fixtures — a brief from a fixture plan's own criteria, a passed critic check; never read by an agent at work. |

## Backward compatibility

**P061, P062, P063 and P065 are legacy plans.** They were planned and, where
delivered, executed under `legacy_epic_release_mode`. P064 and P068 do not alter
their history, do not migrate them, and do not retroactively reinterpret their
completion: `aid-plan-fsm.sh inventory --apply` stamps such plans
`legacy_epic_release_mode` explicitly rather than inferring anything about them.
P062 additionally remains `write_only_until` its preconditions are met; the P068
amendment to its E10 precondition changes what that precondition means under the
new model, not P062's status.
