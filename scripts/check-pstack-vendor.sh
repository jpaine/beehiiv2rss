#!/usr/bin/env bash
# CI guard: opt-in pstack playbooks/skills exist with guards; routers must not auto-select them.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CURSOR_DIR="$ROOT/.cursor"
SKILLS_DIR="$CURSOR_DIR/skills"
OPT_IN_GUARD='Jeffrey explicitly invokes it by name'

fail=0
err() {
  echo "ERROR: $*" >&2
  fail=1
}

REQUIRED=(
  "$SKILLS_DIR/poteto-mode/playbooks/shipping.md"
  "$SKILLS_DIR/poteto-mode/playbooks/autonomous-run.md"
  "$SKILLS_DIR/poteto-mode/playbooks/autopilot-full.md"
  "$SKILLS_DIR/principle-never-block-on-the-human/SKILL.md"
)

for path in "${REQUIRED[@]}"; do
  if [[ ! -f "$path" ]]; then
    err "missing opt-in artifact: $path"
    continue
  fi
  if ! grep -q "$OPT_IN_GUARD" "$path"; then
    err "opt-in guard missing in $path"
  fi
done

POTETO_MODE="$SKILLS_DIR/poteto-mode/SKILL.md"
if [[ ! -f "$POTETO_MODE" ]]; then
  err "missing $POTETO_MODE"
else
  if ! grep -q 'disable-model-invocation: true' "$POTETO_MODE"; then
    err "poteto-mode must keep disable-model-invocation: true"
  fi
  AUTO_SELECT_PATTERNS=(
    'playbooks/shipping\.md'
    'playbooks/autonomous-run\.md'
    'playbooks/autopilot-full\.md'
    'principle-never-block-on-the-human'
    '\*\*Shipping\*\* playbook'
    '\*\*Autonomous run\*\*'
    '\*\*Autopilot-full\*\*'
  )
  for pat in "${AUTO_SELECT_PATTERNS[@]}"; do
    if grep -qE "$pat" "$POTETO_MODE" 2>/dev/null; then
      err "poteto-mode must not auto-select opt-in artifact (pattern: $pat)"
      grep -nE "$pat" "$POTETO_MODE" >&2 || true
    fi
  done
fi

PRINCIPLES_INDEX="$SKILLS_DIR/principles-index.md"
if [[ -f "$PRINCIPLES_INDEX" ]] && grep -q 'never-block-on-the-human' "$PRINCIPLES_INDEX" 2>/dev/null; then
  err "principles-index must not list principle-never-block-on-the-human (opt-in only)"
fi

RULE="$CURSOR_DIR/rules/agent-pr-and-safety.mdc"
if [[ ! -f "$RULE" ]]; then
  err "missing $RULE"
else
  if ! grep -q 'draft' "$RULE"; then
    err "agent-pr-and-safety must require draft PRs"
  fi
  if ! grep -q 'Green CI before handoff' "$RULE"; then
    err "agent-pr-and-safety must require green CI on the PR head SHA"
  fi
  if ! grep -q 'Never merge any pull request' "$RULE"; then
    err "agent-pr-and-safety must forbid agents from merging pull requests"
  fi
  if ! grep -q 'migrations/' "$RULE" || ! grep -q 'drizzle/' "$RULE"; then
    err "agent-pr-and-safety must exclude migration paths from agent merges"
  fi
  if ! grep -q 'gh pr merge --auto' "$RULE"; then
    err "agent-pr-and-safety must forbid gh pr merge --auto"
  fi
  if ! grep -q 'Jeffrey explicitly invokes' "$RULE"; then
    err "agent-pr-and-safety must document the Jeffrey opt-in named-invocation exception"
  fi
  if ! grep -q 'shipping' "$RULE" || ! grep -q 'autonomous-run' "$RULE" || ! grep -q 'autopilot-full' "$RULE" || ! grep -q 'never-block-on-the-human' "$RULE"; then
    err "agent-pr-and-safety must name all four opt-in artifacts in the named-invocation exception"
  fi
fi

if [[ "$fail" -ne 0 ]]; then
  exit 1
fi
echo "pstack vendor check: OK"
