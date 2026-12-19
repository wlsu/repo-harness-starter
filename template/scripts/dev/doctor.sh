#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
missing=0

printf '== Doctor ==\n'

if command -v git >/dev/null 2>&1; then
  printf -- '- git: ok\n'
else
  printf -- '- git: missing\n'
  missing=1
fi

for path in \
  "AGENTS.md" \
  "CLAUDE.md" \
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
    printf -- '- %s: ok\n' "$path"
  else
    printf -- '- %s: missing\n' "$path"
    missing=1
  fi
done

if [[ -f "$repo_root/package.json" ]]; then
  printf -- '- package.json: present\n'
else
  printf -- '- package.json: not present (shell scripts are still usable)\n'
fi

if [[ "$missing" -eq 0 ]]; then
  printf '\nHarness doctor passed.\n'
else
  printf '\nHarness doctor found missing files.\n' >&2
  exit 1
fi
