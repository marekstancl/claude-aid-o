#!/usr/bin/env bash
# aid-release.sh — Deterministic version bumping with config-driven file registry
# Usage:
#   aid-release.sh auto [--dry-run] [--force]   # auto-detect bump from conventional commits
#   aid-release.sh <patch|minor|major> [--dry-run] [--force]  # explicit bump
#   aid-release.sh prepare-plan <plan_id> --bump <auto|patch|minor|major>
#                  --plan-branch <branch> [--project-root <path>] [--dry-run]
#   aid-release.sh tag-plan <plan_id> --merge-sha <sha> --version <X.Y.Z>
#                  [--project-root <path>]      # P068 Step 5 — the ONE plan tag
#
# ── SUBCOMMAND DISPATCH (P068 Step 1) ──────────────────────────────────────
# This script had NO main() and NO dispatch: `BUMP_TYPE="${1:?...}"` was read
# at the top and the whole body ran unconditionally at source time. Adding a
# second entry point therefore meant a RESTRUCTURE, not an insertion: the
# original body is now split into functions and the LEGACY entry point
# (`auto|patch|minor|major`) is preserved EXACTLY — same argument parsing,
# same order of operations, same messages, same `git add -u` + commit + tag.
# Anything that is not the literal token `prepare-plan` in $1 goes down the
# legacy path, including no arguments at all (which still hits the same
# `${1:?Usage: ...}` error).
#
# ── WHY prepare-plan EXISTS ────────────────────────────────────────────────
# The plan-final boundary freezes ONE immutable candidate commit and reviews
# it. The version metadata must therefore already be IN that candidate —
# nothing may be committed after the reviews start. `prepare-plan` applies the
# version-file edits and the CHANGELOG entry, commits them on the plan branch,
# and stops: NO tag, NO push. Tagging happens once, later, at merge time.
#
# It also fixes a staging defect that only matters for a frozen candidate. The
# legacy path stages `git add "${UPDATED[@]}"` and then an UNQUALIFIED
# `git add -u`, which sweeps in every modified tracked file in the worktree.
# For a per-EPIC release that is merely untidy; for a candidate that is about
# to be sealed, hashed and reviewed it is a correctness defect — unrelated
# dirt would silently become part of the reviewed and tagged commit.
# `prepare-plan` refuses to run on a dirty tree and stages ONLY the explicit
# version-file list, so the prepare commit contains exactly the version edits.
#
# Version source (single source of truth, auto-detected):
#   1. CHANGELOG.md  (## [X.Y.Z])
#   2. package.json  (.version)
#   3. pyproject.toml (version = "X.Y.Z")
#
# Version targets (what gets updated):
#   - Always: the source file itself
#   - If .aid-o/config/project.yaml has `versioning.files[]`: update those
#   - If no config: update only source + any CHANGELOG.md found
#
# Auto-detection rules (conventional commits since last tag):
#   feat: → minor | fix: → patch | feat!/BREAKING CHANGE → major
#   chore:/docs:/refactor:/test: → no bump (exit 0)

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# shellcheck disable=SC1091
source "${SCRIPT_DIR}/lib/aid-ancillary.sh"   # P073 Step 14 — the ONE ancillary/delivery classifier
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/lib/aid-release-scope.sh" 2>/dev/null || true  # P089 Step 9 — the ONE release-scope authority
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/lib/aid-test-tier.sh"   # aid_test_names_plan_refs — the test-name guard

# Find repo root (walk up from CWD, not from script location)
REPO_ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"

# ─── Shared stage 1: argument parsing + bump-type resolution ─────────────
# Byte-for-byte the original top-of-script block, wrapped in a function. The
# `${1:?...}` still fires identically when the script is called with no
# arguments, because the legacy dispatch arm forwards "$@" unchanged.
_release_parse_args_and_resolve_bump() {
BUMP_TYPE="${1:?Usage: aid-release.sh <auto|patch|minor|major> [--dry-run] [--force --reason <text>]}"
DRY_RUN=false
FORCE=false
FORCE_REASON=""
# P073 Step 9: this was the ONE unaudited bypass in the system — the FSM guard
# below even RECOMMENDED `--force` with no reason and no record anywhere. It
# now requires a reason and writes the same audit records every other force in
# this codebase writes.
local local_i=2
while [[ "$local_i" -le "$#" ]]; do
  case "${!local_i}" in
    --dry-run) DRY_RUN=true ;;
    --force) FORCE=true ;;
    --reason)
      local_i=$(( local_i + 1 ))
      FORCE_REASON="${!local_i:-}"
      ;;
  esac
  local_i=$(( local_i + 1 ))
done
if [[ "$FORCE" == "true" && "${#FORCE_REASON}" -lt 20 ]]; then
  echo "ERROR: --force requires --reason with at least 20 characters (got ${#FORCE_REASON})." >&2
  echo "       A release-gate bypass with no recorded reason is the one unaudited" >&2
  echo "       override this codebase had; it is now a forensic record like every other." >&2
  echo "  aid-release.sh ${BUMP_TYPE} --force --reason '<why bypassing the FSM guard is correct here>'" >&2
  exit 1
fi
if [[ "$FORCE" != "true" && -n "$FORCE_REASON" ]]; then
  echo "ERROR: --reason was supplied without --force — it bypasses nothing and must not look like it did." >&2
  exit 1
fi

# ─── Auto-detection from conventional commits ────────────────────────────

LAST_TAG=""
if [[ "$BUMP_TYPE" == "auto" ]]; then
  LAST_TAG=$(git -C "$REPO_ROOT" describe --tags --abbrev=0 2>/dev/null || echo "")

  if [[ -z "$LAST_TAG" ]]; then
    echo "No previous tag found — defaulting to patch" >&2
    BUMP_TYPE="patch"
  else
    COMMITS=$(git -C "$REPO_ROOT" log "${LAST_TAG}..HEAD" --oneline --no-merges 2>/dev/null || true)

    # ── P089 Step 9: the SCOPE decides first, the labels only afterwards ────
    # This file used to carry its own copy of the pre-push hook's label logic,
    # so a range the hook let through could still be told here that it owed a
    # bump. There is now one authority for "does this range require a release?",
    # and it is asked before any subject line is read. `no_config` (or the
    # library being unavailable at all) keeps the label behaviour whole, which
    # is the same fail-open direction the hook takes.
    if declare -F aid_release_scope_evaluate >/dev/null 2>&1; then
      aid_release_scope_evaluate "$REPO_ROOT" "$LAST_TAG" HEAD || true
      case "${_AID_RS_VERDICT:-}" in
        exempt|no_commits)
          echo "Every change since $LAST_TAG is inside the release-exempt paths (or carries a No-Release footer) — no version bump needed." >&2
          if [[ -n "${_RELEASE_NOBUMP_HOOK:-}" ]]; then "$_RELEASE_NOBUMP_HOOK"; fi
          exit 0
          ;;
      esac
      # The commits the scope EXEMPTED must not drive the bump type either: a
      # `feat:` carrying a No-Release footer would otherwise still choose minor.
      # The kept list is what `aid_release_scope_evaluate` already walked and
      # published — re-deriving it here would be a fourth pass over the range,
      # through a private helper of another file.
      local _kept="" _sha _short
      while IFS= read -r _sha; do
        [[ -n "$_sha" ]] || continue
        _short="$(git -C "$REPO_ROOT" log -1 --format='%h %s' "$_sha" 2>/dev/null)"
        [[ -n "$_short" ]] && _kept+="${_short}"$'\n'
      done <<< "${_AID_RS_COMMITS:-}"
      [[ -n "$_kept" ]] && COMMITS="${_kept%$'\n'}"
    fi

    if [[ -z "$COMMITS" ]]; then
      echo "No commits since $LAST_TAG — nothing to release." >&2
      # P068 Step 5: a plan-mode caller must be able to distinguish "no bump was
      # needed" from "the bump failed" AFTER this function has exited the whole
      # script. The hook records `version: none` in release-prep.json first, so
      # plan-merge-to-main knows not to call tag-plan. Legacy callers set no hook
      # and see byte-identical behaviour.
      if [[ -n "${_RELEASE_NOBUMP_HOOK:-}" ]]; then "$_RELEASE_NOBUMP_HOOK"; fi
      exit 0
    fi

    HAS_BREAKING=false
    HAS_FEAT=false
    HAS_FIX=false

    while IFS= read -r line; do
      msg="${line#* }"
      if [[ "$msg" =~ ^feat!: ]] || [[ "$msg" =~ BREAKING\ CHANGE ]]; then
        HAS_BREAKING=true
      elif [[ "$msg" =~ ^feat ]]; then
        HAS_FEAT=true
      elif [[ "$msg" =~ ^fix ]]; then
        HAS_FIX=true
      fi
    done <<< "$COMMITS"

    if $HAS_BREAKING; then
      BUMP_TYPE="major"
    elif $HAS_FEAT; then
      BUMP_TYPE="minor"
    elif $HAS_FIX; then
      BUMP_TYPE="patch"
    else
      # A plan's own commits ("step 3: …", "merge(epic): …") carry no type, so
      # "no feat, no fix" says nothing about them: in a plan, ask instead of
      # guessing "no bump" (P101 was a new command and read as nothing).
      local _untyped=0
      [[ -n "${_AID_RELEASE_PLAN_MODE:-}" ]] \
        && _untyped="$(sed 's/^[^ ]* //' <<< "$COMMITS" | grep -Evc '^(chore|docs|refactor|test|tests|perf|build|ci|style|revert|release)(\([^)]*\))?!?:' || true)"
      if [[ "${_untyped:-0}" -gt 0 ]]; then
        echo "PRECONDITION FAIL: --bump auto cannot read this plan: ${_untyped} commit(s) since $LAST_TAG carry no conventional type (a plan's step and merge commits), and none says feat or fix." >&2
        echo "next: aid-release.sh prepare-plan <plan_id> --bump minor|patch --plan-branch <branch>  (minor for a new command or behaviour, patch for fixes)" >&2
        exit 1
      fi
      echo "Only chore/docs/refactor/test commits since $LAST_TAG — no version bump needed." >&2
      if [[ -n "${_RELEASE_NOBUMP_HOOK:-}" ]]; then "$_RELEASE_NOBUMP_HOOK"; fi
      exit 0
    fi

    COMMIT_COUNT=$(echo "$COMMITS" | wc -l)
    echo "Auto-detected: $BUMP_TYPE (from $COMMIT_COUNT commits since $LAST_TAG)" >&2
  fi
fi

case "$BUMP_TYPE" in
  patch|minor|major) ;;
  *) echo "ERROR: bump type must be auto|patch|minor|major" >&2; exit 1 ;;
esac
}

# ─── Shared stage 2: Layer 2 FSM state check ─────────────────────────────
# Legacy-only. `prepare-plan` deliberately does NOT run this: it guards the
# per-EPIC FSM (aid-fsm.sh's run states), which is exactly the machinery a
# plan-branch plan structurally skips. The plan-final runner enforces its own,
# stricter precondition instead (plan_state == PLAN_SYNC, clean tree).
_release_fsm_guard() {
STATE_FILE=""
if [[ -d "$REPO_ROOT/.aid-o/work/runs/" ]]; then
  STATE_FILE=$(find "$REPO_ROOT/.aid-o/work/runs/" \( -name "fsm-state.yaml" -o -name "state.yaml" \) -print -quit 2>/dev/null)
fi
# Also check evidence dirs
if [[ -z "$STATE_FILE" && -d "$REPO_ROOT/.aid-o/work/evidence/" ]]; then
  STATE_FILE=$(find "$REPO_ROOT/.aid-o/work/evidence/" -name "fsm-state.yaml" -exec grep -q "state: EXECUTE\|state: GATES\|state: READY" {} \; -print -quit 2>/dev/null)
fi

# P073: decide WOULD-HAVE-BLOCKED independently of --force. The old shape read
# the state only on the non-forced path, so a forced run never learned whether
# the guard was actually going to block — and then recorded a waiver claiming
# fsm_release_guard was bypassed whenever ANY state file existed. An
# independent review reproduced that: a DONE/release run under `runs/` (the
# first `find` has no state filter) produced an audit record asserting a bypass
# that never happened.
FSM_WOULD_BLOCK=false
if [[ -n "$STATE_FILE" ]]; then
  FSM_STATE=$(grep '^state:' "$STATE_FILE" | awk '{print $2}' || true)
  DONE_PHASE=$(grep '^done_phase:' "$STATE_FILE" | awk '{print $2}' || true)
  if [[ "$FSM_STATE" == "DONE" && "$DONE_PHASE" != "release" ]]; then
    FSM_WOULD_BLOCK=true
  elif [[ "$FSM_STATE" =~ ^(READY|EXECUTE|GATES|ESCALATION)$ ]]; then
    FSM_WOULD_BLOCK=true
  fi
fi

if [[ "$FSM_WOULD_BLOCK" == "true" && "$FORCE" != "true" ]]; then
  if [[ "$FSM_STATE" == "DONE" && "$DONE_PHASE" != "release" ]]; then
    echo "ERROR: FSM state is DONE but done_phase=${DONE_PHASE:-<not set>}." >&2
    echo "Finish the run's release phase, or bypass with an audited, recorded reason:" >&2
    echo "  aid-release.sh ${BUMP_TYPE} --force --reason '<why this bypass is correct>'" >&2
    exit 1
  elif [[ "$FSM_STATE" =~ ^(READY|EXECUTE|GATES|ESCALATION)$ ]]; then
    echo "ERROR: FSM state is ${FSM_STATE} — run still in progress." >&2
    echo "Finish the run, or bypass with an audited, recorded reason:" >&2
    echo "  aid-release.sh ${BUMP_TYPE} --force --reason '<why this bypass is correct>'" >&2
    exit 1
  fi
fi

# P073 Step 9: a force that actually bypassed a live FSM guard writes the same
# three-record trail every other force in this codebase writes. Recorded only
# when the guard WOULD HAVE BLOCKED — the mere existence of a state file is not
# a bypass, and claiming one that never happened corrupts the audit trail in
# the opposite direction from the hole this step closed.
if [[ "$FORCE" == "true" && "$FSM_WOULD_BLOCK" == "true" ]]; then
  _release_record_force "$STATE_FILE"
fi
}

# ---------------------------------------------------------------------------
# _release_record_force <state_file> — the audited record for the legacy
# --force. Fail-closed on the artifact, matching the plan-FSM force: a bypass
# that cannot be recorded does not happen.
# ---------------------------------------------------------------------------
_release_record_force() {
  local state_file="$1"
  local operator="${USER:-unknown}"
  local now; now="$(date -u '+%Y-%m-%dT%H:%M:%SZ')"
  local fname_ts; fname_ts="$(date -u '+%Y%m%dT%H%M%SZ')"
  local head_sha; head_sha="$(git -C "$REPO_ROOT" rev-parse HEAD 2>/dev/null || echo unknown)"
  local fsm_state; fsm_state="$(grep '^state:' "$state_file" 2>/dev/null | awk '{print $2}' || echo unknown)"

  # Where the receipt goes: the active run's evidence dir when there is one,
  # else a repo-root-adjacent file with a stderr note — never silently skipped.
  local dir="" wbase=""
  dir="$(dirname "$state_file")"
  if [[ -d "$dir" && -w "$dir" ]]; then
    wbase="${dir}/waiver-release-force-${fname_ts}"
  elif [[ -d "$REPO_ROOT/.aid-o/work" ]]; then
    wbase="${REPO_ROOT}/.aid-o/work/release-force-${fname_ts}"
    echo "NOTE: no writable run evidence dir — recording the release force under ${wbase}" >&2
  else
    wbase="${REPO_ROOT}/.aid-release-force-${fname_ts}"
    echo "NOTE: no .aid-o workspace — recording the release force under ${wbase}" >&2
  fi
  # Second precision plus a plain `mv` let two forces inside one second leave a
  # single audit record. Pick the first free name and publish with `mv -n`.
  local wfile="${wbase}.json" _wn=0
  while [[ -e "$wfile" ]]; do
    _wn=$(( _wn + 1 ))
    if [[ "$_wn" -gt 100 ]]; then
      echo "ERROR: cannot find a free release force-receipt name — refusing a silent bypass." >&2
      exit 1
    fi
    wfile="${wbase}-${_wn}.json"
  done

  command -v jq >/dev/null 2>&1 || {
    echo "ERROR: cannot record the release force — jq is unavailable; refusing a silent bypass." >&2
    exit 1
  }
  local payload json
  payload="$(jq -nc --arg wc "aid-release:fsm_guard" --arg rs "$FORCE_REASON" \
    --arg wb "$operator" --arg wa "$now" \
    '{waived_check:$wc, reason:$rs, waived_by:$wb, waived_at:$wa, scope:"run", visible:true}')" || {
      echo "ERROR: cannot render the release force receipt — refusing a silent bypass." >&2
      exit 1
    }
  json="$(jq -n --arg created_at "$now" --arg head_sha "$head_sha" \
    --arg state "$fsm_state" --arg sf "$state_file" --argjson waiver "$payload" \
    '{
      schema_version: "aid-2.0",
      artifact_type: "waiver",
      producer: "aid-release.sh@force-override",
      created_at: $created_at,
      control_protocol: "aid-2.0",
      revision: {head_sha: $head_sha, head_is_current: true, freshness: "current"},
      status: "blocked",
      verdict: {kind: "none", ready: false},
      provenance: {dispatch_mode: "deterministic", generated_by_tool: "aid-release.sh"},
      waiver: $waiver,
      forced_override: true,
      records: "precondition_bypass",
      bypassed_preconditions: ["fsm_release_guard"],
      bypassed_state: $state,
      bypassed_state_file: $sf
    }')" || {
      echo "ERROR: cannot render the release force receipt — refusing a silent bypass." >&2
      exit 1
    }
  printf '%s\n' "$json" > "${wfile}.tmp.$$" 2>/dev/null && mv -n "${wfile}.tmp.$$" "$wfile" 2>/dev/null && [[ ! -e "${wfile}.tmp.$$" ]] || {
    rm -f "${wfile}.tmp.$$" 2>/dev/null || true
    echo "ERROR: cannot write the release force receipt at ${wfile} — refusing a silent bypass." >&2
    exit 1
  }

  # BEST-EFFORT BY DESIGN, and stated here so it is never mistaken for a
  # fail-closed guarantee (an adversarial review read it as one). Two
  # authorities are deliberately different: the WAIVER RECEIPT above is the
  # authoritative record and IS fail-closed — a bypass that cannot be
  # receipted does not happen. The cross-plan audit log is a convenience
  # index, and every other force in this codebase appends to it with the same
  # `|| true` contract (see fsm_emit_audit_log). Making this one abort the
  # release would make an unwritable index file — a condition that loses no
  # evidence, since the receipt is already durable — block a PM's last resort.
  bash "${SCRIPT_DIR}/aid-audit-log.sh" append \
    --epic-id "release" --run-id "aid-release.sh" \
    --event "release_force_override" \
    --reason "$FORCE_REASON" --operator "$operator" \
    --bypassed-state "$fsm_state" --receipt "$(basename "$wfile")" \
    --output "${REPO_ROOT}/.aid-o/work/audit-log.jsonl" 2>/dev/null || true

  echo "FORCE: FSM release guard bypassed (state ${fsm_state}) — recorded at ${wfile}" >&2
}

# ─── Version-probe primitive (P073 Step 2) ──────────────────────────────
#
# Every "optional" version probe in this script goes through here. Three
# distinct outcomes, none of them silent:
#   - a match      -> _PROBE_RESULT holds the FIRST match, return 0
#   - no match     -> _PROBE_RESULT is empty, return 0 (the caller's own
#                     downstream logic decides what that means)
#   - unreadable / a genuine grep error -> an ERROR naming the file, return 1
#                     (callers `|| exit 1`)
#
# Two things this deliberately does NOT do:
#   - it does not pipe through `head -1`. Closing the pipe early can leave
#     grep killed by SIGPIPE, and under `set -o pipefail` that non-zero
#     status is indistinguishable from "no match" — a `|| VAR=""` fallback
#     would then DISCARD a match that was genuinely found. Measured on this
#     machine: a ~290 KB CHANGELOG reproduces exit 141 on 20/20 runs.
#     `grep -m1` keeps the probe a single process with meaningful exit codes.
#   - it does not blanket-mask the exit status. grep distinguishes 1 (no
#     match) from >=2 (a real error, including a file that became unreadable
#     after the `-r` test), and only the former is treated as "no match".
# _release_changelog_version <file> [first|highest] — a `## [X.Y.Z]` header OUTSIDE fenced code blocks (``` or
#   ~~~): the top one (first: the section a release renames or prepends above — default) or the highest number
#   (highest: the version a plan already raised, --bump none). A project that shows an example header in a "how to
#   write an entry" block (WAN: `## [0.15.0]` above the real 0.41.0) was read as that example (WAN P112, P113, 3.9.1).
#   Sets _PROBE_RESULT like _release_probe_first (empty: no section); `-` reads stdin.
_release_changelog_version() {
  local file="$1" mode="${2:-first}"
  _PROBE_RESULT=""
  [[ "$file" == - || -r "$file" ]] || { echo "ERROR: cannot read $file while detecting version" >&2; return 1; }
  # awk itself picks the first one and reads to the end: `| head -1` closed the pipe early, awk died of SIGPIPE and
  # pipefail stopped the release of a project with a long CHANGELOG without a word.
  _PROBE_RESULT="$(awk -v mode="$mode" '/^[[:space:]]*(```|~~~)/ { fence = !fence; next }
    !fence && match($0, /^## \[[0-9]+\.[0-9]+\.[0-9]+\]/) && (mode == "highest" || !seen++) { print substr($0, 5, RLENGTH - 5) }' "$file" \
    | sort -V | tail -1)" || return 1
  return 0
}

_PROBE_RESULT=""
_release_probe_first() {
  local file="$1" pattern="$2" out rc
  _PROBE_RESULT=""
  if [[ ! -r "$file" ]]; then
    echo "ERROR: cannot read $file while detecting version" >&2
    return 1
  fi
  out="$(grep -m1 -oP "$pattern" "$file")" && rc=0 || rc=$?
  if [[ "$rc" -ge 2 ]]; then
    echo "ERROR: failed to read $file while detecting version (grep exit $rc)" >&2
    return 1
  fi
  # `-o` can emit more than one match from the single matched line; the
  # callers all want the first.
  _PROBE_RESULT="${out%%$'\n'*}"
  return 0
}

# ─── Detect version source (single source of truth) ─────────────────────
#
# Two-source detection (IMP-093 fix, v2.19.1):
#   - CHANGELOG_HEADER   = newest "## [X.Y.Z]" in CHANGELOG.md (may be a
#                          pre-written entry for the upcoming release)
#   - RELEASED_VERSION   = .version field of plugin.json / marketplace.json
#                          / package.json (= last actually released version)
#
# CURRENT (= the version we bump from) is RELEASED_VERSION when available,
# otherwise CHANGELOG_HEADER. This prevents the 3x-observed bug where a
# pre-written CHANGELOG entry for the upcoming release was treated as the
# current released version and then renamed to the bumped version, silently
# collapsing prior version's history.

_release_detect_version() {
VERSION_SOURCE=""
CHANGELOG_HEADER=""
RELEASED_VERSION=""
CURRENT=""

# Read newest CHANGELOG header (if exists).
# P073 Step 2: this script runs under `set -euo pipefail`, so a grep that
# simply finds nothing returned 1 and used to kill the run BEFORE the explicit
# "Cannot detect version" diagnostic below could ever print. See
# _release_probe_first for the three-way outcome this now has.
if [[ -f "$REPO_ROOT/CHANGELOG.md" ]]; then
  _release_changelog_version "$REPO_ROOT/CHANGELOG.md" || exit 1
  CHANGELOG_HEADER="$_PROBE_RESULT"
fi

# Read actually released version from JSON sources (preferred over CHANGELOG)
for jf in \
  "$REPO_ROOT/plugins/aid-orchestrator/.claude-plugin/plugin.json" \
  "$REPO_ROOT/.claude-plugin/marketplace.json" \
  "$REPO_ROOT/package.json"; do
  [[ -f "$jf" ]] || continue
  if command -v jq &>/dev/null; then
    v=$(jq -r '.version // .metadata.version // empty' "$jf" 2>/dev/null || true)
    if [[ -n "$v" && "$v" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
      RELEASED_VERSION="$v"
      VERSION_SOURCE="$(basename "$jf")"
      break
    fi
  fi
done

# Fallback to pyproject.toml if no JSON found
if [[ -z "$RELEASED_VERSION" && -f "$REPO_ROOT/pyproject.toml" ]]; then
  # P073 Step 2: a pyproject.toml with no top-level `version = "X.Y.Z"` line
  # (a workspace root, a poetry file using a different key) must FALL THROUGH
  # to the diagnostic below, not abort the script here.
  _release_probe_first "$REPO_ROOT/pyproject.toml" '^version\s*=\s*"\K[0-9]+\.[0-9]+\.[0-9]+' || exit 1
  RELEASED_VERSION="$_PROBE_RESULT"
  [[ -n "$RELEASED_VERSION" ]] && VERSION_SOURCE="pyproject.toml"
fi

# CURRENT (bump from) = RELEASED_VERSION if available, otherwise CHANGELOG_HEADER
if [[ -n "$RELEASED_VERSION" ]]; then
  CURRENT="$RELEASED_VERSION"
elif [[ -n "$CHANGELOG_HEADER" ]]; then
  CURRENT="$CHANGELOG_HEADER"
  VERSION_SOURCE="CHANGELOG.md"
fi

if [[ -z "$CURRENT" ]]; then
  echo "ERROR: Cannot detect version. Need plugin.json/marketplace.json/package.json/pyproject.toml or CHANGELOG.md (## [X.Y.Z])." >&2
  exit 1
fi

echo "Version source: $VERSION_SOURCE ($CURRENT)"
[[ -n "$CHANGELOG_HEADER" && "$CHANGELOG_HEADER" != "$CURRENT" ]] && \
  echo "Note: CHANGELOG header is $CHANGELOG_HEADER (pre-written), released version is $CURRENT — will prepend new entry instead of renaming."

IFS='.' read -r MAJOR MINOR PATCH <<< "$CURRENT"
case "$BUMP_TYPE" in
  patch) NEW_VERSION="${MAJOR}.${MINOR}.$((PATCH + 1))" ;;
  minor) NEW_VERSION="${MAJOR}.$((MINOR + 1)).0" ;;
  major) NEW_VERSION="$((MAJOR + 1)).0.0" ;;
esac

echo "Bumping: $CURRENT → $NEW_VERSION ($BUMP_TYPE)"
}

# ─── Update version files ───────────────────────────────────────────────

_release_update_files() {
TODAY=$(date +%Y-%m-%d)
UPDATED=()

# P073 EPIC 1: record which paths were ALREADY dirty before this run touched
# anything, so a later refusal can roll back exactly what IT changed and never
# clobber an operator's pre-existing edit. See _release_rollback_updated.
_RELEASE_PREDIRTY=""
if git -C "$REPO_ROOT" rev-parse --git-dir >/dev/null 2>&1; then
  _RELEASE_PREDIRTY="$(git -C "$REPO_ROOT" status --porcelain 2>/dev/null | sed 's/^...//')"
fi

# IMP-093 fix: CHANGELOG header logic depends on whether it's pre-written
# for the upcoming release (header == NEW_VERSION) or stale at the previously
# released version (header == CURRENT). Skip rename in either case.

# _release_version_sealed <version> — 0 when <version> is already TAGGED in this
# repository, i.e. it is history.
#
# P079 Step 10 (IMP-482): both CHANGELOG retitle sites are a blind
# `sed 's/## \[$CURRENT\].*/## [$NEW_VERSION]/'`. Applied to a version that
# already shipped, that does not "update a stale header" — it RENAMES a
# released entry, and the new release silently absorbs the old one's history.
# A tag is the repository's own record that a version was published, so a
# tagged version's heading is immutable: tools append above it, never rewrite
# it.
#
# FAILS CLOSED. If the tag lookup itself cannot run (not a git repo, no git),
# the answer is unknown, and rewriting history on a guess is the one outcome
# worth preventing — the caller stops and names the manual step.
_release_version_sealed() {
  local ver="${1:-}" out=""
  [[ -n "$ver" ]] || return 1
  if ! out="$(git -C "$REPO_ROOT" tag -l "v${ver}" "${ver}" 2>/dev/null)"; then   # vX.Y.Z or a bare X.Y.Z tag (3.13.0)
    echo "ERROR: aid-release.sh: cannot list tags in ${REPO_ROOT}, so whether v${ver} is already released is unknown — refusing to rewrite a CHANGELOG heading on a guess. Set the new heading by hand, or run from the repository." >&2
    exit 1
  fi
  [[ -n "$out" ]]
}

update_changelog() {
  local file="$1"
  # P083 Step 3: callers append $file to UPDATED[] only when this function
  # actually edited it — a no-op run must not count toward the printed total,
  # the rollback set, or the staging set.
  _UPDATE_CHANGELOG_CHANGED=0
  [[ -f "$file" ]] || return 0
  # P073 Step 2: a CHANGELOG with no version ledger at all (a landing page)
  # must reach the prepend branch below, not abort the release mid-update —
  # and a SIGPIPE-truncated probe must never make a populated CHANGELOG look
  # headerless (which would prepend a duplicate entry).
  local header
  _release_changelog_version "$file" || exit 1
  header="$_PROBE_RESULT"
  if [[ "$header" == "$NEW_VERSION" ]]; then
    # Pre-written entry for upcoming release — header already correct, no-op.
    echo "Skipped: $file (header already $NEW_VERSION — pre-written entry)"
  elif [[ "$header" == "$CURRENT" ]] && ! _release_version_sealed "$CURRENT"; then
    # Stale header at an UNRELEASED current version — bump to new (existing
    # behaviour, and the only case where a retitle is a correction).
    sed -i "s/## \[$CURRENT\].*/## [$NEW_VERSION] — $TODAY/" "$file"
    echo "Updated: $file (header $CURRENT → $NEW_VERSION)"
    _UPDATE_CHANGELOG_CHANGED=1
  else
    # Different state: prepend a new entry above the current top entry.
    # This handles the case where CHANGELOG has been edited but doesn't match
    # current OR new version (e.g., pre-written for an even newer version).
    if [[ "$header" == "$CURRENT" ]]; then
      echo "Sealed: v$CURRENT is tagged — its heading is preserved; prepending a new $NEW_VERSION entry instead"
    fi
    local tmp; tmp=$(mktemp)
    {
      head -4 "$file"   # # Changelog header + intro lines
      echo ""
      echo "## [$NEW_VERSION] — $TODAY"
      echo ""
      echo "### Changed"
      echo ""
      echo "- _PM/agent: fill in entry content_"
      echo ""
      tail -n +5 "$file"
    } > "$tmp" && mv "$tmp" "$file"
    echo "Updated: $file (prepended new $NEW_VERSION entry — fill in content)"
    _UPDATE_CHANGELOG_CHANGED=1
  fi
}

case "$VERSION_SOURCE" in
  CHANGELOG.md|plugin.json|marketplace.json)
    # A JSON source is bumped by the versioning.files[] loop below, but
    # CHANGELOG.md still gets its entry here either way (when it exists).
    if [[ -f "$REPO_ROOT/CHANGELOG.md" ]]; then
      update_changelog "$REPO_ROOT/CHANGELOG.md"
      if [[ "$_UPDATE_CHANGELOG_CHANGED" -eq 1 ]]; then
        UPDATED+=("$REPO_ROOT/CHANGELOG.md")
      fi
    fi
    ;;
  package.json)
    tmp=$(mktemp)
    jq ".version = \"$NEW_VERSION\"" "$REPO_ROOT/package.json" > "$tmp" && mv "$tmp" "$REPO_ROOT/package.json"
    UPDATED+=("$REPO_ROOT/package.json")
    echo "Updated: $REPO_ROOT/package.json (json: .version)"
    ;;
  pyproject.toml)
    sed -i "s/^version = \"$CURRENT\"/version = \"$NEW_VERSION\"/" "$REPO_ROOT/pyproject.toml"
    UPDATED+=("$REPO_ROOT/pyproject.toml")
    echo "Updated: $REPO_ROOT/pyproject.toml (toml: version)"
    ;;
esac

# Read versioning config from project.yaml if it exists
PROJECT_YAML="$REPO_ROOT/.aid-o/config/project.yaml"
if [[ -f "$PROJECT_YAML" ]] && command -v python3 &>/dev/null; then
  # Parse versioning.files[] from YAML
  python3 -c "
import yaml, json, sys
try:
    d = yaml.safe_load(open('$PROJECT_YAML'))
    files = d.get('versioning', {}).get('files', [])
    for f in files:
        print(json.dumps(f))
except:
    pass
" 2>/dev/null | while IFS= read -r entry; do
    FILE_PATH=$(echo "$entry" | python3 -c "import json,sys; print(json.load(sys.stdin).get('path',''))")
    FILE_TYPE=$(echo "$entry" | python3 -c "import json,sys; print(json.load(sys.stdin).get('type',''))")
    FILE_FIELD=$(echo "$entry" | python3 -c "import json,sys; print(json.load(sys.stdin).get('field','version'))")
    FILE_PATTERN=$(echo "$entry" | python3 -c "import json,sys; print(json.load(sys.stdin).get('pattern',''))")

    FULL_PATH="$REPO_ROOT/$FILE_PATH"
    [[ -f "$FULL_PATH" ]] || { echo "WARNING: $FILE_PATH not found, skipping" >&2; continue; }

    # P083 Step 4: a branch that changed nothing `continue`s past the collect
    # step below, so a no-match or a true no-op is never counted as an update.
    # json/toml stay unconditional (out of scope for this step).
    case "$FILE_TYPE" in
      json)
        tmp=$(mktemp)
        jq ".$FILE_FIELD = \"$NEW_VERSION\"" "$FULL_PATH" > "$tmp" && mv "$tmp" "$FULL_PATH"
        echo "Updated: $FILE_PATH (json: .$FILE_FIELD)"
        ;;
      regex)
        # P083 Step 4: sed cannot tell "already at the new version" apart
        # from "matches neither version" — both leave the file unchanged.
        # Substitute unconditionally (so a file with BOTH an already-current
        # row and a still-stale row gets the stale row fixed — the "matches
        # more than one line, substitutes all" edge case), then classify by
        # whether the file actually changed, not by pre-guessing per file.
        SEARCH=$(echo "$FILE_PATTERN" | sed "s/{VERSION}/$CURRENT/g")
        REPLACE=$(echo "$FILE_PATTERN" | sed "s/{VERSION}/$NEW_VERSION/g")
        _before_sha=$(sha256sum "$FULL_PATH" | awk '{print $1}')
        sed -i "s|$SEARCH|$REPLACE|g" "$FULL_PATH"
        _after_sha=$(sha256sum "$FULL_PATH" | awk '{print $1}')
        if [[ "$_before_sha" != "$_after_sha" ]]; then
          echo "Updated: $FILE_PATH (regex)"
        elif grep -q -- "$REPLACE" "$FULL_PATH" 2>/dev/null; then
          echo "Already current: $FILE_PATH (regex) — already matches the new-version pattern"
          continue
        else
          echo "MISS: $FILE_PATH (regex) — configured pattern matched neither the current nor the new version: $FILE_PATTERN"
          continue
        fi
        ;;
      toml)
        sed -i "s/^${FILE_FIELD} = \"$CURRENT\"/${FILE_FIELD} = \"$NEW_VERSION\"/" "$FULL_PATH"
        echo "Updated: $FILE_PATH (toml: $FILE_FIELD)"
        ;;
      changelog)
        # IMP-093 fix: use prepend-aware update_changelog helper instead of
        # blind sed-rename, to preserve pre-written entries.
        update_changelog "$FULL_PATH"
        [[ "$_UPDATE_CHANGELOG_CHANGED" -eq 1 ]] || continue
        ;;
    esac
    # Collect for git add (in subshell — use temp file).
    echo "$FULL_PATH" >> /tmp/aid-release-updated-$$
  done

  # Read back updated files from temp
  if [[ -f /tmp/aid-release-updated-$$ ]]; then
    while IFS= read -r f; do
      UPDATED+=("$f")
    done < /tmp/aid-release-updated-$$
    rm -f /tmp/aid-release-updated-$$
  fi
else
  # No config — fallback: find and update common files
  # Additional CHANGELOGs
  for cl in $(find "$REPO_ROOT" -maxdepth 4 -name "CHANGELOG.md" ! -path "*/node_modules/*" 2>/dev/null); do
    [[ "$cl" == "$REPO_ROOT/CHANGELOG.md" ]] && continue
    # A file whose TOP heading is already the new version is a pre-written
    # entry — exactly the `header == NEW_VERSION` no-op `update_changelog` has
    # for the primary CHANGELOG. Without it this loop finds $CURRENT further
    # down the file and prepends a placeholder ABOVE a finished entry, which is
    # how a release ends up with two headings for one version.
    if grep -m1 -qE "^## \[${NEW_VERSION//./\\.}\]" "$cl" 2>/dev/null; then
      echo "Skipped: $cl (header already $NEW_VERSION — pre-written entry)"
      continue
    fi
    if grep -q "## \[$CURRENT\]" "$cl" 2>/dev/null; then
      # P079 Step 10: the same seal as update_changelog above — this fallback
      # applies the identical blind sed, so it takes the identical branch:
      # preserve the released heading AND prepend a new entry. Skipping the
      # file entirely would leave a canonical CHANGELOG behind at the old
      # version while the rest of the release moved on.
      if _release_version_sealed "$CURRENT"; then
        cl_tmp=$(mktemp)
        {
          head -4 "$cl"
          echo ""
          echo "## [$NEW_VERSION] — $TODAY"
          echo ""
          echo "### Changed"
          echo ""
          echo "- _PM/agent: fill in entry content_"
          echo ""
          tail -n +5 "$cl"
        } > "$cl_tmp" && mv "$cl_tmp" "$cl"
        UPDATED+=("$cl")
        echo "Sealed: v$CURRENT is tagged — $cl keeps its heading; prepended a new $NEW_VERSION entry"
        continue
      fi
      sed -i "s/## \[$CURRENT\].*/## [$NEW_VERSION] — $TODAY/" "$cl"
      UPDATED+=("$cl")
      echo "Updated: $cl (changelog)"
    fi
  done

  # JSON files with .version field
  for jf in $(find "$REPO_ROOT" -maxdepth 4 \( -name "plugin.json" -o -name "marketplace.json" -o -name "package.json" \) ! -path "*/node_modules/*" 2>/dev/null); do
    if jq -e ".version == \"$CURRENT\"" "$jf" &>/dev/null; then
      tmp=$(mktemp)
      jq ".version = \"$NEW_VERSION\"" "$jf" > "$tmp" && mv "$tmp" "$jf"
      UPDATED+=("$jf")
      echo "Updated: $jf (json .version)"
    fi
    # Also check metadata.version (marketplace.json). P083 Step 3: that file
    # has NO top-level .version, so the former "don't double-add" skip here
    # left it edited but absent from UPDATED[] — invisible to the count, the
    # staging loop AND the rollback. Every branch now adds; the array is
    # deduplicated below, so a file matching several branches still counts once.
    if jq -e ".metadata.version == \"$CURRENT\"" "$jf" &>/dev/null; then
      tmp=$(mktemp)
      jq ".metadata.version = \"$NEW_VERSION\"" "$jf" > "$tmp" && mv "$tmp" "$jf"
      UPDATED+=("$jf")
      echo "Updated: $jf (json .metadata.version)"
    fi
    # plugins[0].version
    if jq -e ".plugins[0].version == \"$CURRENT\"" "$jf" &>/dev/null; then
      tmp=$(mktemp)
      jq ".plugins[0].version = \"$NEW_VERSION\"" "$jf" > "$tmp" && mv "$tmp" "$jf"
      UPDATED+=("$jf")
      echo "Updated: $jf (json .plugins[0].version)"
    fi
  done

  # README.md with version pattern
  for readme in $(find "$REPO_ROOT" -maxdepth 3 -name "README.md" ! -path "*/node_modules/*" 2>/dev/null); do
    if grep -q "v$CURRENT" "$readme" 2>/dev/null; then
      sed -i "s/v$CURRENT/v$NEW_VERSION/g" "$readme"
      UPDATED+=("$readme")
      echo "Updated: $readme (readme version refs)"
    fi
    if grep -q "Plugin: $CURRENT" "$readme" 2>/dev/null; then
      sed -i "s/Plugin: $CURRENT/Plugin: $NEW_VERSION/" "$readme"
      UPDATED+=("$readme")
      echo "Updated: $readme (Plugin: version)"
    fi
  done
fi

# P083 Step 3: de-duplicate BEFORE the count, the staging loop, and the
# rollback — a file matched by more than one branch above (e.g.
# marketplace.json's .metadata.version AND .plugins[0].version) must appear
# once, not twice, in the printed total, `git add`, or the rollback set.
if [[ "${#UPDATED[@]}" -gt 0 ]]; then
  mapfile -t UPDATED < <(printf '%s\n' "${UPDATED[@]}" | sort -u)
fi

echo ""
echo "Updated ${#UPDATED[@]} files total."
}

# ─── CHANGELOG entry validation (P073 Step 3) ───────────────────────────
#
# `update_changelog` writes the literal placeholder below when it PREPENDS a
# new section, and until now nothing ever read it back — a release could be
# committed, tagged and published with "fill in entry content" as its entire
# user-facing description. This is the checker; the two call sites are
# `cmd_prepare_plan` (whose commit becomes the frozen, reviewed candidate —
# the high-value hook) and the legacy `_release_commit_and_tag`.
#
# Blocking conditions, all three about the TARGET version's own section:
#   - the section is absent (including "the file uses a heading format this
#     script cannot locate" — never a silent pass)
#   - the section still contains the exact generated placeholder line
#   - the section has no CONTENT at all (e.g. only a `### Changed` heading).
#     Deliberately format-agnostic: a nested list, a table, prose, or a bullet
#     whose first word is italic (`- _Breaking_: ...`) are all legitimate
#     user-facing entries. An earlier, stricter form required a top-level
#     `- ` bullet and would have blocked every one of them — a false refusal
#     is exactly what this plan's loosening directive forbids.
# A placeholder in an OLDER section is historical debt: reported on stderr,
# never blocking.
_RELEASE_CHANGELOG_PLACEHOLDER='- _PM/agent: fill in entry content_'

# _release_changelog_section <file> <version> — prints the target section's
# body (everything between `## [<version>]` and the next `## [` heading).
_release_changelog_section() {
  local file="$1" version="$2"
  awk -v ver="$version" '
    index($0, "## [" ver "]") == 1 { inblock = 1; next }
    inblock && index($0, "## [") == 1 { exit }
    inblock { print }
  ' "$file"
}

# _release_validate_changelog_entry <file> <version> — 0 = entry is real,
# 1 = blocked (message on stderr naming file, version and the required edit).
_release_validate_changelog_entry() {
  local file="$1" version="$2"
  [[ -f "$file" ]] || return 0

  if ! grep -qF "## [${version}]" "$file"; then
    echo "PRECONDITION FAIL: CHANGELOG entry for ${version} in ${file} is incomplete — no '## [${version}]' section was found (this script locates entries by that exact heading form); add the section with a real user-facing description and rerun" >&2
    return 1
  fi

  local block
  block="$(_release_changelog_section "$file" "$version")"

  # `--` is required: the placeholder literal starts with "- ", which grep
  # would otherwise parse as an option.
  if grep -qxF -- "$_RELEASE_CHANGELOG_PLACEHOLDER" <<<"$block"; then
    echo "PRECONDITION FAIL: CHANGELOG entry for ${version} in ${file} is incomplete — replace the placeholder with a real user-facing description and rerun" >&2
    return 1
  fi

  # At least one line of real content: anything that is neither blank nor a
  # Markdown heading. The exact generated placeholder was already rejected
  # above, so this only has to catch the empty-section case (a bare
  # `### Changed` with nothing under it).
  if ! grep -qE -- '^[[:space:]]*[^[:space:]#]' <<<"$block"; then
    echo "PRECONDITION FAIL: CHANGELOG entry for ${version} in ${file} is incomplete — the section has no content; add a real user-facing description and rerun" >&2
    return 1
  fi

  # Historical placeholders elsewhere in the file: debt, reported once per
  # offending section, never blocking this release.
  local stale
  stale="$(awk -v ver="$version" -v ph="$_RELEASE_CHANGELOG_PLACEHOLDER" '
    index($0, "## [") == 1 { section = $0; intarget = (index($0, "## [" ver "]") == 1); next }
    !intarget && $0 == ph && section != "" && !(section in seen) { seen[section] = 1; print section }
  ' "$file")"
  if [[ -n "$stale" ]]; then
    while IFS= read -r line; do
      [[ -n "$line" ]] || continue
      echo "WARNING: historical placeholder in section ${line%% —*} of ${file} — debt, not blocking" >&2
    done <<<"$stale"
  fi
  return 0
}

# _release_rollback_updated — undo this run's version-file edits.
#
# P073 EPIC 1 (whole-EPIC review finding). Step 3's CHANGELOG gate refuses
# AFTER _release_update_files has already rewritten plugin.json/marketplace.json
# and prepended the CHANGELOG section. Because this script derives CURRENT from
# those very files, the refusal used to leave a half-applied bump: the operator
# filled in the 2.0.1 entry the message asked for, reran, and the tool released
# 2.0.2 — silently orphaning the entry they had just written. Measured on a
# fixture before this rollback existed.
#
# Only paths this run made dirty are restored: anything already dirty when the
# run started is left exactly as the operator had it.
_release_rollback_updated() {
  git -C "$REPO_ROOT" rev-parse --git-dir >/dev/null 2>&1 || {
    echo "WARNING: not a git repository — the version-file edits from this run were left in place and must be reverted by hand before rerunning" >&2
    return 0
  }
  if [[ "${#UPDATED[@]}" -eq 0 ]]; then
    echo "Nothing to roll back — no version files were updated by this run." >&2
    return 0
  fi
  local f rel restored="" failed=""
  for f in "${UPDATED[@]:-}"; do
    [[ -n "$f" ]] || continue
    rel="$(realpath -m --relative-to="$REPO_ROOT" -- "$f" 2>/dev/null)" || rel="$f"
    # Already dirty before this run → not ours to revert. P083 Step 3: named
    # in the output rather than silently skipped — "rolled back successfully"
    # while a pre-dirty file is left untouched must not read as "nothing to
    # report" for that file.
    if grep -qxF -- "$rel" <<<"$_RELEASE_PREDIRTY"; then
      echo "SKIPPED (already dirty before this run, left as-is): ${rel}" >&2
      continue
    fi
    if git -C "$REPO_ROOT" checkout -- "$rel" 2>/dev/null; then
      restored+="${rel} "
    else
      # P083 Step 3: a rollback that cannot restore a file must not report
      # success — name the file and the version it is stranded at.
      failed+="${rel} "
    fi
  done
  if [[ -n "$restored" ]]; then
    echo "Rolled back this run's version-file edits so a rerun bumps from the same base: ${restored}" >&2
  fi
  if [[ -n "$failed" ]]; then
    echo "ERROR: could not roll back the following file(s), which remain stranded at ${NEW_VERSION}: ${failed}" >&2
    return 1
  fi
  return 0
}

# _release_validate_updated_changelogs <version> — runs the check over every
# CHANGELOG.md in the current UPDATED[] set, PLUS the primary
# $REPO_ROOT/CHANGELOG.md unconditionally. Returns 1 if ANY is incomplete.
#
# P083 Step 3: the primary CHANGELOG must be validated regardless of whether
# THIS run's UPDATED[] contains it — update_changelog's pre-written-entry
# no-op branch (target header already == NEW_VERSION) correctly no longer adds
# it to UPDATED[] (that "edit" never happened), but a placeholder written by
# an EARLIER run still must not ship silently just because this run made no
# further edit to it.
_release_validate_updated_changelogs() {
  local version="$1" f rc=0
  # A secondary CHANGELOG.md outside the version registry that this run did not
  # touch is deliberately NOT validated — that would be a new blocking gate on
  # repositories the release path never wrote to, which the plan's loosening
  # directive forbids.
  if [[ -f "$REPO_ROOT/CHANGELOG.md" ]]; then
    _release_validate_changelog_entry "$REPO_ROOT/CHANGELOG.md" "$version" || rc=1
  fi
  for f in "${UPDATED[@]:-}"; do
    [[ -n "$f" ]] || continue
    [[ "$(basename "$f")" == "CHANGELOG.md" ]] || continue
    [[ "$f" != "$REPO_ROOT/CHANGELOG.md" ]] || continue   # already checked above
    _release_validate_changelog_entry "$f" "$version" || rc=1
  done
  return "$rc"
}

# ─── Git commit + tag (LEGACY path only) ─────────────────────────────────

_release_commit_and_tag() {
cd "$REPO_ROOT"

# P073 Step 3: refuse to commit or tag a release whose own CHANGELOG entry is
# still the generated placeholder. Exits BEFORE the commit, so the edits stay
# in the worktree for correction.
if ! _release_validate_updated_changelogs "$NEW_VERSION"; then
  _release_rollback_updated
  echo "No release commit and no tag were created. If the generated placeholder section was rolled back with the rest of this run's edits, add a '## [${NEW_VERSION}]' section with a real user-facing description to your CHANGELOG and rerun — the rerun will bump from the same base." >&2
  exit 1
fi

git add "${UPDATED[@]}" 2>/dev/null || true
# Also add any files updated in the config loop (may have been missed)
git add -u

LAST_FEAT=$(git log -1 --oneline "${LAST_TAG:-HEAD~1}..HEAD" --no-merges --grep="^feat" | sed 's/^[a-f0-9]* //' || echo "$BUMP_TYPE bump")
git commit -m "release: v${NEW_VERSION} — ${LAST_FEAT}"
git tag -a "v${NEW_VERSION}" -m "Release v${NEW_VERSION}"

echo ""
echo "Released v${NEW_VERSION} (tagged locally). Push main (git push origin main), verify the installed plugin, then push the tag (git push origin v${NEW_VERSION})."
}

# =============================================================================
# LEGACY ENTRY POINT — aid-release.sh <auto|patch|minor|major> [--dry-run] [--force]
#
# The original script, unchanged in behaviour: resolve bump → FSM guard →
# detect version → dry-run exit → update files → commit + tag.
# =============================================================================
_release_legacy_bump() {
  _release_test_names_guard   # first: `auto` can exit 0 inside the parser (exempt range, test:/docs: only)
  _release_tier_guard
  _release_parse_args_and_resolve_bump "$@"
  _release_fsm_guard
  _release_detect_version

  if $DRY_RUN; then
    echo "[DRY RUN] Would update version to $NEW_VERSION"
    exit 0
  fi

  _release_update_files
  _release_commit_and_tag
}

# ─── Test names: a case added since the last tag says what it guards ───────
# A solo release never passes plan-finalize, so the same check runs here, on
# the range this release ships plus the tracked edits `git add -u` would take.
# Before the parser (whose `auto` arm can exit 0), --dry-run's exit and any
# file change; --force does not
# bypass it (renaming a case is a minute's work).
_release_test_names_guard() {
  local tag out rc=0 file name
  tag="$(git -C "$REPO_ROOT" describe --tags --abbrev=0 2>/dev/null)" || tag=""
  if [[ -z "$tag" ]]; then
    echo "INFO [test_named_after_plan] no previous tag — nothing to compare the test names against" >&2
    return 0
  fi
  out="$(aid_test_names_plan_refs "$REPO_ROOT" "$tag")" || rc=$?
  (( rc == 0 )) && return 0
  if (( rc == 1 )); then
    while IFS=$'\t' read -r file name; do
      echo "FAIL [test_named_after_plan] ${file}: \"${name}\" — name the behaviour it guards; the plan, finding or backlog number belongs in the commit message" >&2
    done <<<"$out"
  else
    echo "FAIL [test_named_after_plan] cannot diff ${tag} against the working tree — the names of the added tests were not checked" >&2
  fi
  echo "PRECONDITION FAIL: test names to fix first — nothing was changed." >&2
  exit 1
}

# ─── Test tiers: the project's own tier check, before anything changes ──────
# The tier check is a gate of every plan, and every solo release since 3.0.0
# went out without it: the merge path grew to 15 min over a 10-min budget and
# the check said so to nobody (PM, 15. 10. 2026). So a release runs the
# project's `tier_lint` gate command when its execution.yaml defines one;
# a project without it is not checked. Not bypassed by --force.
_release_tier_guard() {
  local cfg="$REPO_ROOT/.aid-o/config/execution.yaml" cmd out
  [[ -f "$cfg" ]] || return 0
  if ! cmd="$(yq -r '.gates.tier_lint.command // ""' "$cfg" 2>/dev/null)"; then
    echo "FAIL [tier_lint] cannot read $cfg — the test tiers were not checked" >&2
    echo "PRECONDITION FAIL: nothing was changed." >&2
    exit 1
  fi
  [[ -n "$cmd" ]] || return 0
  if ! out="$(cd "$REPO_ROOT" && bash -c "$cmd" 2>&1)"; then
    printf '%s\n' "$out" | grep -vE '^\s*$' | tail -12 >&2 || true
    echo "FAIL [tier_lint] the test tiers break the standard — move or speed up the suites it names; a suite already sped up is re-measured with run-all-tests.sh --tier <t> --timing (AID_DURATIONS_DIR = the nightly journal)" >&2
    echo "PRECONDITION FAIL: nothing was changed." >&2
    exit 1
  fi
}

# =============================================================================
# cmd_prepare_plan <plan_id> --bump <auto|patch|minor|major>
#                  --plan-branch <branch> [--project-root <path>] [--dry-run]
#
# The plan-final version-preparation step. Applies the version-file edits and
# the CHANGELOG entry driven by .aid-o/config/project.yaml `versioning.files[]`
# (the same registry the legacy path uses — one implementation, not a fork),
# commits them on the plan branch as
#     release: prepare v<version> for <plan_id>
# and exits WITHOUT tagging or pushing.
#
# ORDER: this runs while the plan is still in PLAN_SYNC — BEFORE the candidate
# is frozen — so it never requires a `candidate_sha` that does not exist yet,
# and the candidate that IS frozen afterwards already contains the release
# metadata.
#
# THREE guarantees the legacy path does not give:
#   1. Clean tree required UP FRONT. Refuses rather than sweeping unrelated
#      modifications into a commit that is about to be frozen and reviewed.
#   2. Explicit staging only. `git add` receives exactly the files this run
#      reports as updated — never `git add -u`. After staging, the staged set
#      is re-read from Git and any file outside the updated list aborts the
#      commit, so the guarantee is checked, not merely intended.
#   3. Idempotent under crash-resume. If HEAD is already a prepare commit for
#      this plan, the existing commit is REUSED (no-op, exit 0) rather than
#      bumping a second time — the version files already carry the new version,
#      so a naive re-run would bump 2.62.2 → 2.62.3.
#
# Exit codes: 0 success or documented no-op (no bump needed / already
# prepared / dry run), 1 precondition failure, 2 usage error.
# =============================================================================

# ── release-prep.json — the record `plan-merge-to-main` reads to decide whether
#    to tag at all (P068 Step 5) ────────────────────────────────────────────
#
# `prepare-plan --bump auto` may legitimately resolve to NO bump (only chore:/
# docs: commits since the last tag). It then makes no version commit, the
# candidate's version equals the already-released one, and calling
# `tag-plan --version <that version>` would FAIL, because a tag for it already
# exists on an older commit. A no-bump plan merging and closing with no new tag
# is a legal outcome, not a tag-plan failure — so the resolved version, or the
# literal string `none`, is recorded here and plan-merge-to-main calls tag-plan
# only when a new version was actually prepared.
#
# LOCATION: the plan's runtime state directory, because prepare-plan runs BEFORE
# `--stage freeze` and the plan-final run directory does not exist yet.
# `--stage freeze` copies this file into the run directory it allocates, so the
# record also lives with the attempt's evidence; plan-merge-to-main reads the
# run-directory copy first and falls back to this canonical one.
_release_plan_state_dir() {
  local plan_id="$1"
  local common_dir root
  common_dir="$(git -C "$REPO_ROOT" rev-parse --path-format=absolute --git-common-dir 2>/dev/null)" || common_dir=""
  if [[ -n "$common_dir" ]]; then root="$(dirname "$common_dir")"; else root="$REPO_ROOT"; fi
  printf '%s/.aid-o/work/plan-state/%s' "$root" "$plan_id"
}

# _release_carried_version — the version the checkout at REPO_ROOT carries now (the same reading the bump starts
# from: plugin/marketplace/package JSON, pyproject.toml, else the newest CHANGELOG header); empty when none
_release_carried_version() {   # [<rev>] [changelog] — of that commit (its files read from git), else of the checkout;
  # the version the bump starts from (CURRENT), or with `changelog` the newest CHANGELOG header
  local rev="${1:-}" which="${2:-current}" tmp f
  if [[ -n "$rev" ]]; then
    git -C "$REPO_ROOT" rev-parse -q --verify "${rev}^{commit}" >/dev/null 2>&1 || return 0
    tmp="$(mktemp -d)" || return 0
    for f in CHANGELOG.md plugins/aid-orchestrator/.claude-plugin/plugin.json .claude-plugin/marketplace.json package.json pyproject.toml; do
      git -C "$REPO_ROOT" cat-file -e "${rev}:${f}" 2>/dev/null || continue
      mkdir -p "${tmp}/$(dirname "$f")"; git -C "$REPO_ROOT" show "${rev}:${f}" > "${tmp}/${f}" 2>/dev/null
    done
    ( set +e; REPO_ROOT="$tmp"; BUMP_TYPE=patch; _release_detect_version >/dev/null 2>&1
      [[ "$which" == changelog ]] && printf '%s' "$CHANGELOG_HEADER" || printf '%s' "$CURRENT" ) 2>/dev/null || true
    rm -rf "$tmp"; return 0
  fi
  ( set +e; BUMP_TYPE=patch; _release_detect_version >/dev/null 2>&1
    [[ "$which" == changelog ]] && printf '%s' "$CHANGELOG_HEADER" || printf '%s' "$CURRENT" ) 2>/dev/null || true
}

# _release_write_prep_record <plan_id> <plan_branch> <bump> <version|none>
_release_write_prep_record() {
  local plan_id="$1" plan_branch="$2" bump="$3" version="$4"
  local dir; dir="$(_release_plan_state_dir "$plan_id")"
  mkdir -p "$dir" || { echo "PRECONDITION FAIL: cannot create ${dir} for release-prep.json" >&2; return 1; }
  local head=""
  head="$(git -C "$REPO_ROOT" rev-parse HEAD 2>/dev/null)" || head=""
  local ts; ts="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  # 3.13.0: the version the candidate CARRIES and the tree the record belongs to — freeze checks both, so a version
  # changed after the preparation is caught at the freeze, not at the tag (WAN P116 28. 10. 2026: 0.45.0 recorded,
  # 0.46.0 carried, the tag failed after the merge)
  local carried tree clv; carried="$(_release_carried_version HEAD)"; clv="$(_release_carried_version HEAD changelog)"
  tree="$(git -C "$REPO_ROOT" rev-parse 'HEAD^{tree}' 2>/dev/null)" || tree=""
  jq -n --arg p "$plan_id" --arg b "$plan_branch" --arg bump "$bump" \
        --arg v "$version" --arg h "$head" --arg ts "$ts" --arg cv "$carried" --arg clv "$clv" --arg t "$tree" \
    '{schema_version:"aid-release-prep-1.1", plan_id:$p, plan_branch:$b,
      bump_requested:$bump, version:$v, prepare_commit:$h, prepared_at:$ts,
      intent: (if $v == "none" then "none" else "release" end), candidate_version: $cv, changelog_version: $clv, tree: $t}' \
    > "${dir}/release-prep.json.tmp" \
    && mv "${dir}/release-prep.json.tmp" "${dir}/release-prep.json" \
    || { rm -f "${dir}/release-prep.json.tmp"; echo "PRECONDITION FAIL: could not write ${dir}/release-prep.json" >&2; return 1; }
  return 0
}

cmd_prepare_plan() {
  local plan_id="" bump="" plan_branch="" project_root="" dry=false again=false
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --bump)
        [[ $# -ge 2 ]] || { echo "ERROR: prepare-plan: --bump requires a value." >&2; exit 2; }
        bump="$2"; shift 2 ;;
      --plan-branch)
        [[ $# -ge 2 ]] || { echo "ERROR: prepare-plan: --plan-branch requires a value." >&2; exit 2; }
        plan_branch="$2"; shift 2 ;;
      --project-root)
        [[ $# -ge 2 ]] || { echo "ERROR: prepare-plan: --project-root requires a value." >&2; exit 2; }
        project_root="$2"; shift 2 ;;
      --dry-run) dry=true; shift ;;
      --again) again=true; shift ;;   # 3.13.0: prepare once more on top of an earlier prepare commit (a higher version)
      --*) echo "ERROR: prepare-plan: unknown flag: $1" >&2; exit 2 ;;
      *)
        if [[ -z "$plan_id" ]]; then plan_id="$1"
        else echo "ERROR: prepare-plan: unexpected argument: $1" >&2; exit 2; fi
        shift ;;
    esac
  done

  if [[ -z "$plan_id" || -z "$bump" || -z "$plan_branch" ]]; then
    echo "Usage: aid-release.sh prepare-plan <plan_id> --bump <auto|patch|minor|major|none> --plan-branch <branch> [--project-root <path>] [--dry-run]" >&2
    exit 2
  fi
  if ! [[ "$plan_id" =~ ^P[0-9]{3}$ ]]; then
    echo "ERROR: prepare-plan: plan_id must match ^P[0-9]{3}\$ (got '${plan_id}')" >&2
    exit 2
  fi
  case "$bump" in
    auto|patch|minor|major|none) ;;
    *) echo "ERROR: prepare-plan: --bump must be auto|patch|minor|major|none (got '${bump}')" >&2; exit 2 ;;
  esac

  # Re-resolve REPO_ROOT against --project-root when given (the top-level
  # resolution walked up from the invoking CWD, which a runner may not share).
  if [[ -n "$project_root" ]]; then
    REPO_ROOT="$(cd "$project_root" && git rev-parse --show-toplevel 2>/dev/null)" \
      || { echo "PRECONDITION FAIL: prepare-plan: --project-root '${project_root}' is not inside a git repository." >&2; exit 1; }
  fi
  cd "$REPO_ROOT"

  # ── Must be ON the plan branch. Deliberately a refusal, not a checkout:
  #    silently moving HEAD under a runner that is mid-sequence is exactly the
  #    kind of hidden side effect a frozen candidate must not depend on.
  local head_branch=""
  head_branch="$(git -C "$REPO_ROOT" symbolic-ref --short -q HEAD 2>/dev/null)" || head_branch=""
  if [[ "$head_branch" != "$plan_branch" ]]; then
    echo "PRECONDITION FAIL: prepare-plan must run on ${plan_branch}, but HEAD is on '${head_branch:-<detached>}' — check out the plan branch first; this command will not move HEAD for you." >&2
    exit 1
  fi

  # ── Crash-resume convergence: HEAD is already this plan's prepare commit ──
  local head_subject=""
  head_subject="$(git -C "$REPO_ROOT" log -1 --format=%s 2>/dev/null)" || head_subject=""
  if ! ${again:-false} && [[ "$head_subject" =~ ^release:\ prepare\ v([0-9]+\.[0-9]+\.[0-9]+)\ for\ ${plan_id}$ ]]; then
    echo "Already prepared: ${head_subject} (HEAD $(git -C "$REPO_ROOT" rev-parse --short HEAD)) — reusing the existing commit, no second bump." >&2
    # Re-assert the record on the resume path too: a crash between the commit and
    # the record would otherwise leave plan-merge-to-main with no way to know a
    # version WAS prepared, and it would silently skip the one tag.
    $dry || _release_write_prep_record "$plan_id" "$plan_branch" "$bump" "${BASH_REMATCH[1]}" || return 1
    echo "${BASH_REMATCH[1]}"
    return 0
  fi

  # ── --bump none: a step of the plan already raised the version and wrote its CHANGELOG section (a
  #    project whose CLAUDE.md says so — WAN P109 18. 10. 2026 had to fake a prepare commit). Nothing is
  #    edited or committed; the version is the newest CHANGELOG header, which must be above the last tag.
  if [[ "$bump" == none ]]; then
    local cv="" lt=""
    # read from the COMMIT, never the working file: an uncommitted header would be recorded against a
    # prepare_commit that does not contain it (Codex, 19. 10. 2026)
    git -C "$REPO_ROOT" diff --quiet HEAD -- CHANGELOG.md 2>/dev/null \
      || { echo "PRECONDITION FAIL: prepare-plan --bump none: CHANGELOG.md has uncommitted changes — commit the version the plan raised first" >&2; exit 1; }
    cv="$(git -C "$REPO_ROOT" show HEAD:CHANGELOG.md 2>/dev/null | { _release_changelog_version - highest >/dev/null && printf '%s' "$_PROBE_RESULT"; } || true)"
    [[ -n "$cv" ]] || { echo "PRECONDITION FAIL: prepare-plan --bump none: CHANGELOG.md has no '## [X.Y.Z]' section — the plan's step writes it with the version it raised, or use --bump auto|patch|minor|major" >&2; exit 1; }
    lt="$(git -C "$REPO_ROOT" tag --merged HEAD -l 'v[0-9]*' 2>/dev/null | sed 's/^v//' | sort -V | tail -1 || true)"   # the highest, not the nearest
    if [[ -n "$lt" ]] && [[ "$(printf '%s\n%s\n' "$lt" "$cv" | sort -V | tail -1)" == "$lt" ]]; then
      echo "PRECONDITION FAIL: prepare-plan --bump none: the newest CHANGELOG section is ${cv}, not above the last tag v${lt} — the version was not raised; use --bump auto|patch|minor|major" >&2; exit 1
    fi
    if $dry; then echo "[DRY RUN] Would record v${cv} for ${plan_id} as already prepared (no commit, no tag)"; return 0; fi
    _release_write_prep_record "$plan_id" "$plan_branch" "none" "$cv" || return 1
    echo "Already raised by the plan: v${cv} (CHANGELOG), above v${lt:-<no tag>} — recorded, nothing committed." >&2
    echo "$cv"
    return 0
  fi

  # ── Clean tree required BEFORE any edit (guarantee 1). Same exclusion list
  #    as aid-plan-fsm.sh's own preflight: gitignored/runtime paths that are
  #    "dirty" by design are not real blockers.
  local dirty
  dirty="$(git -C "$REPO_ROOT" status --porcelain --untracked-files=no \
    | aid_ancillary_filter_porcelain --mode legacy5 || true)"
  if [[ -n "$dirty" ]]; then
    echo "PRECONDITION FAIL: prepare-plan refuses to run with modified tracked files — they would be swept into the commit that is about to become the frozen, reviewed candidate. Commit or stash first:" >&2
    printf '%s\n' "$dirty" >&2
    exit 1
  fi

  # ── The shared version machinery (one implementation with the legacy path).
  #    `auto` resolving to "no bump" exits 0 from inside here, before any file
  #    is touched — a chore/docs-only plan legitimately makes no commit and the
  #    candidate is simply the current plan head.
  # The no-bump hook: `_release_parse_args_and_resolve_bump` exits the whole
  # script when `auto` resolves to no bump, so the `version: none` record has to
  # be written from inside it. A dry run records nothing (it changes nothing).
  if ! $dry; then
    _AID_PREP_PLAN_ID="$plan_id"; _AID_PREP_PLAN_BRANCH="$plan_branch"; _AID_PREP_BUMP="$bump"
    _release_prepare_plan_record_none() {
      _release_write_prep_record "$_AID_PREP_PLAN_ID" "$_AID_PREP_PLAN_BRANCH" "$_AID_PREP_BUMP" "none" || true
    }
    _RELEASE_NOBUMP_HOOK=_release_prepare_plan_record_none
  fi

  _AID_RELEASE_PLAN_MODE=1 _release_parse_args_and_resolve_bump "$bump"
  _release_detect_version

  if $dry; then
    echo "[DRY RUN] Would prepare v${NEW_VERSION} for ${plan_id} on ${plan_branch} (no commit, no tag)"
    return 0
  fi

  _release_update_files

  # P073 Step 3: this commit becomes the frozen, REVIEWED candidate, so a
  # placeholder entry here would be reviewed and released as the release's
  # user-facing description. Exits before any `git add`, leaving the worktree
  # uncommitted for correction — matching the precondition style below.
  if ! _release_validate_updated_changelogs "$NEW_VERSION"; then
    _release_rollback_updated
    echo "PRECONDITION FAIL: prepare-plan will not freeze a candidate whose CHANGELOG entry is incomplete — nothing was staged or committed. Add a '## [${NEW_VERSION}]' section with a real user-facing description and rerun; the rerun bumps from the same base." >&2
    exit 1
  fi

  # ── Explicit staging only (guarantee 2) ─────────────────────────────────
  if [[ ${#UPDATED[@]} -eq 0 ]]; then
    echo "PRECONDITION FAIL: prepare-plan resolved a ${BUMP_TYPE} bump to v${NEW_VERSION} but updated no files — refusing to make an empty prepare commit." >&2
    exit 1
  fi

  local f
  for f in "${UPDATED[@]}"; do
    [[ -n "$f" ]] || continue
    git -C "$REPO_ROOT" add -- "$f" \
      || { echo "PRECONDITION FAIL: cannot stage ${f}" >&2; exit 1; }
  done

  # Re-read what is ACTUALLY staged and prove it is a subset of the intended
  # list. A version-file edit that failed partway (guarantee: Error Handling)
  # leaves the tree dirty and this command exits non-zero — no candidate is
  # frozen afterwards because --stage freeze refuses a dirty tree.
  local staged unexpected=""
  staged="$(git -C "$REPO_ROOT" diff --cached --name-only)"
  local want="" rel
  for f in "${UPDATED[@]}"; do
    [[ -n "$f" ]] || continue
    rel="$(realpath -m --relative-to="$REPO_ROOT" -- "$f" 2>/dev/null)" || rel="$f"
    want+="${rel}"$'\n'
  done
  while IFS= read -r rel; do
    [[ -n "$rel" ]] || continue
    grep -qxF "$rel" <<<"$want" || unexpected+="${rel}"$'\n'
  done <<<"$staged"
  if [[ -n "$unexpected" ]]; then
    echo "PRECONDITION FAIL: files outside the version-file registry are staged — refusing to fold them into the prepare commit:" >&2
    printf '%s' "$unexpected" >&2
    exit 1
  fi
  if [[ -z "$staged" ]]; then
    echo "PRECONDITION FAIL: nothing staged after the version-file edits — refusing to make an empty prepare commit." >&2
    exit 1
  fi

  git -C "$REPO_ROOT" commit -q -m "release: prepare v${NEW_VERSION} for ${plan_id}" \
    || { echo "PRECONDITION FAIL: prepare commit failed — the version edits remain staged." >&2; exit 1; }

  _release_write_prep_record "$plan_id" "$plan_branch" "$bump" "$NEW_VERSION" || return 1

  echo "Prepared v${NEW_VERSION} for ${plan_id} on ${plan_branch} at $(git -C "$REPO_ROOT" rev-parse --short HEAD) — no tag, no push." >&2
  echo "$NEW_VERSION"
  return 0
}

# =============================================================================
# cmd_tag_plan <plan_id> --merge-sha <sha> --version <X.Y.Z> [--project-root <p>]
#
# The ONE tag of a plan_branch plan, created on the plan's merge commit on the
# target branch — never per EPIC. Called by `aid-plan-fsm.sh plan-merge-to-main`
# AFTER the merge is published and the lifecycle delivery bindings are written,
# and ONLY when `prepare-plan` actually resolved a version bump (a no-bump plan
# merges and closes with no new tag; see release-prep.json above).
#
# IDEMPOTENT BY CONSTRUCTION — this is the crash-resume contract:
#   - tag absent            -> create it on <merge-sha>, exit 0
#   - tag exists on <merge-sha> -> exit 0, doing nothing (the resumed run of a
#     process that died between the tag and the push finds its own tag)
#   - tag exists ELSEWHERE  -> exit 1, touching nothing. Re-pointing a published
#     tag is never automatic; a released version is immutable.
#
# It NEVER pushes and NEVER moves a branch.
# Exit codes: 0 tagged or already correctly tagged, 1 precondition failure /
# tag collision on another commit, 2 usage error.
# =============================================================================
cmd_tag_plan() {
  local plan_id="" merge_sha="" version="" project_root=""
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --merge-sha)
        [[ $# -ge 2 ]] || { echo "ERROR: tag-plan: --merge-sha requires a value." >&2; exit 2; }
        merge_sha="$2"; shift 2 ;;
      --version)
        [[ $# -ge 2 ]] || { echo "ERROR: tag-plan: --version requires a value." >&2; exit 2; }
        version="$2"; shift 2 ;;
      --project-root)
        [[ $# -ge 2 ]] || { echo "ERROR: tag-plan: --project-root requires a value." >&2; exit 2; }
        project_root="$2"; shift 2 ;;
      --*) echo "ERROR: tag-plan: unknown flag: $1" >&2; exit 2 ;;
      *)
        if [[ -z "$plan_id" ]]; then plan_id="$1"
        else echo "ERROR: tag-plan: unexpected argument: $1" >&2; exit 2; fi
        shift ;;
    esac
  done

  if [[ -z "$plan_id" || -z "$merge_sha" || -z "$version" ]]; then
    echo "Usage: aid-release.sh tag-plan <plan_id> --merge-sha <sha> --version <X.Y.Z> [--project-root <path>]" >&2
    exit 2
  fi
  if ! [[ "$plan_id" =~ ^P[0-9]{3}$ ]]; then
    echo "ERROR: tag-plan: plan_id must match ^P[0-9]{3}\$ (got '${plan_id}')" >&2
    exit 2
  fi
  if ! [[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "ERROR: tag-plan: --version must be X.Y.Z (got '${version}'). The literal 'none' is not a version — a no-bump plan must not call tag-plan at all." >&2
    exit 2
  fi

  if [[ -n "$project_root" ]]; then
    REPO_ROOT="$(cd "$project_root" && git rev-parse --show-toplevel 2>/dev/null)" \
      || { echo "PRECONDITION FAIL: tag-plan: --project-root '${project_root}' is not inside a git repository." >&2; exit 1; }
  fi

  local target=""
  target="$(git -C "$REPO_ROOT" rev-parse --verify --quiet "${merge_sha}^{commit}" 2>/dev/null)" || target=""
  if [[ -z "$target" ]]; then
    echo "PRECONDITION FAIL: tag-plan: --merge-sha '${merge_sha}' does not resolve to a commit — refusing to tag a SHA that is not in this repository." >&2
    exit 1
  fi

  local tag="v${version}"
  local existing=""
  existing="$(git -C "$REPO_ROOT" rev-parse --verify --quiet "refs/tags/${tag}^{commit}" 2>/dev/null)" || existing=""
  if [[ -n "$existing" ]]; then
    if [[ "$existing" == "$target" ]]; then
      echo "Tag ${tag} already exists on ${target} — nothing to do (idempotent)." >&2
      echo "$tag"
      return 0
    fi
    echo "PRECONDITION FAIL: tag-plan: ${tag} already exists and points at ${existing}, not at the plan merge commit ${target}. A released version is immutable — refusing to move the tag. Resolve by preparing a NEW version for ${plan_id}." >&2
    exit 1
  fi

  git -C "$REPO_ROOT" tag -a "$tag" -m "Release ${tag} (${plan_id})" "$target" \
    || { echo "PRECONDITION FAIL: tag-plan: could not create ${tag} on ${target}." >&2; exit 1; }
  echo "Tagged ${tag} on ${target} for ${plan_id} — no push." >&2
  echo "$tag"
  return 0
}

# =============================================================================
# Dispatch. Anything that is not one of the literal plan-mode subcommands
# (`prepare-plan`, `tag-plan`) goes to the legacy entry point with its arguments
# untouched — including the empty argument list.
# =============================================================================
# cmd_rebind <plan_id> --plan-branch <b> [--project-root <p>] [--adopt-version] (AID 3.13.0) — binds the plan's
# release-prep.json to the checkout's current tree WITHOUT bumping: when the carried version is the recorded one, only
# the tree and commit change; when it changed, a release refuses (release_prep_version_changed: prepare again with
# --bump none to take the carried version as the prepared one, or revert the change); a no-release plan takes the
# new carried version only with --adopt-version and stays a no-release plan. Exit 0 bound · 3 version changed · 1 error.
cmd_rebind() {
  local plan_id="" plan_branch="" project_root="" adopt=0
  plan_id="${1:-}"; shift || true
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --plan-branch)  [[ $# -ge 2 ]] || { echo "${0##*/}: ${1:-} needs a value" >&2; return 2 2>/dev/null || exit 2; }; plan_branch="$2"; shift 2 ;;
      --project-root) [[ $# -ge 2 ]] || { echo "${0##*/}: ${1:-} needs a value" >&2; return 2 2>/dev/null || exit 2; }; project_root="$2"; shift 2 ;;
      --adopt-version) adopt=1; shift ;;
      *) echo "ERROR: rebind: unknown argument $1" >&2; exit 2 ;;
    esac
  done
  [[ -n "$plan_id" && -n "$plan_branch" ]] || { echo "Usage: aid-release.sh rebind <plan_id> --plan-branch <b> [--project-root <p>] [--adopt-version]" >&2; exit 2; }
  if [[ -n "$project_root" ]]; then REPO_ROOT="$(cd "$project_root" && git rev-parse --show-toplevel 2>/dev/null)" || exit 1; fi
  local rec; rec="$(_release_plan_state_dir "$plan_id")/release-prep.json"
  jq -e 'type == "object" and (.version | type) == "string"' "$rec" >/dev/null 2>&1 \
    || { echo "REFUSED (release_prep_stale): ${rec} is missing or unreadable — run prepare-plan" >&2; exit 1; }
  local intent recorded carried
  intent="$(jq -r '.intent // (if .version == "none" then "none" else "release" end)' "$rec")"
  # the plan BRANCH, not whatever the checkout has checked out (a plan without its own worktree runs from the primary)
  local rev; rev="$(git -C "$REPO_ROOT" rev-parse -q --verify "refs/heads/${plan_branch}" 2>/dev/null || git -C "$REPO_ROOT" rev-parse HEAD)"
  recorded="$(jq -r '"\(.candidate_version // "")|\(.changelog_version // "")"' "$rec")"
  carried="$(_release_carried_version "$rev")|$(_release_carried_version "$rev" changelog)"
  [[ "$recorded" == "|" ]] && recorded=""
  if [[ -n "$recorded" && "$carried" != "$recorded" ]]; then
    if [[ "$intent" == none && "$adopt" == 1 ]]; then :
    elif [[ "$intent" == none ]]; then
      echo "REFUSED (release_prep_version_changed): ${plan_id} carries ${carried:-no version}, its no-release record ${recorded}" >&2
      echo "  next: aid-release.sh rebind ${plan_id} --plan-branch ${plan_branch} --adopt-version (it stays a no-release plan), or revert the change" >&2
      exit 3
    else
      echo "REFUSED (release_prep_version_changed): ${plan_id} was prepared as ${recorded} and now carries ${carried:-no version} — a commit after the preparation changed it" >&2
      echo "  next: aid-release.sh prepare-plan ${plan_id} --bump none --plan-branch ${plan_branch} (the carried version becomes the prepared one), or revert the change" >&2
      exit 3
    fi
  elif (( adopt )); then
    [[ "$intent" == none ]] || { echo "REFUSED: --adopt-version is for a no-release plan; ${plan_id} is prepared as $(jq -r .version "$rec")" >&2; exit 1; }
  fi
  local tmp="${rec}.tmp.$$"
  jq --arg h "$rev" --arg t "$(git -C "$REPO_ROOT" rev-parse "${rev}^{tree}")" --arg cv "${carried%%|*}" --arg clv "${carried#*|}" \
     --arg at "$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
     '.prepare_commit = $h | .tree = $t | .candidate_version = $cv | .changelog_version = $clv | .intent = (.intent // (if .version == "none" then "none" else "release" end))
      | .rebound_at = $at | .schema_version = "aid-release-prep-1.1"' "$rec" > "$tmp" && mv "$tmp" "$rec" \
    || { rm -f "$tmp"; echo "ERROR: could not rebind ${rec}" >&2; exit 1; }
  echo "rebound ${plan_id}: $(jq -r '"\(.intent) \(.version), carried \(.candidate_version)"' "$rec") at ${rev:0:8}"
}

main() {
  case "${1:-}" in
    rebind)       shift; cmd_rebind "$@" ;;
    carried-version) shift   # [--project-root <p>] [--rev <commit>]
      local _cv_rev=""; while [[ $# -gt 0 ]]; do case "$1" in
        --project-root) [[ $# -ge 2 ]] || { echo "${0##*/}: ${1:-} needs a value" >&2; return 2 2>/dev/null || exit 2; }; REPO_ROOT="$(cd "$2" && git rev-parse --show-toplevel)"; shift 2 ;;
        --rev) [[ $# -ge 2 ]] || { echo "${0##*/}: ${1:-} needs a value" >&2; return 2 2>/dev/null || exit 2; }; _cv_rev="$2"; shift 2 ;; *) shift ;; esac; done
      printf '%s|%s\n' "$(_release_carried_version "$_cv_rev")" "$(_release_carried_version "$_cv_rev" changelog)" ;;
    prepare-plan) shift; cmd_prepare_plan "$@" ;;
    tag-plan)     shift; cmd_tag_plan "$@" ;;
    *) _release_legacy_bump "$@" ;;
  esac
}

main "$@"
