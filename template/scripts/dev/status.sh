#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

printf '== Repo ==\n'
if git -C "$repo_root" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  latest_commit="$(git -C "$repo_root" log --oneline -1 2>/dev/null || true)"
  worktree_status="$(git -C "$repo_root" status --short 2>/dev/null || true)"
  printf -- '- latest commit: %s\n' "${latest_commit:-none}"
  if [[ -n "$worktree_status" ]]; then
    printf -- '- worktree: dirty\n'
  else
    printf -- '- worktree: clean\n'
  fi
else
  printf -- '- git repo: not detected\n'
fi

printf '\n== Harness ==\n'
for path in \
  "AGENTS.md" \
  "docs/next-session.md" \
  "docs/task-board.md" \
  "docs/blockers.md" \
  "docs/lessons-learned.md" \
  "docs/decision-log.md" \
  "docs/runbooks/dev-harness.md" \
  "docs/templates/agent-task.md" \
  "scripts/dev/resume.sh" \
  "scripts/dev/status.sh" \
  "scripts/dev/doctor.sh"
do
  if [[ -e "$repo_root/$path" ]]; then
    printf -- '- %s: present\n' "$path"
  else
    printf -- '- %s: missing\n' "$path"
  fi
done

printf '\n== Next ==\n'
printf -- '- use ./scripts/dev/resume.sh for the full handoff\n'
