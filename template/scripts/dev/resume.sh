#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
next_session="$repo_root/docs/next-session.md"

printf '== Resume ==\n'
printf -- '- Run ./scripts/dev/doctor.sh first if you have not checked the environment yet.\n'
printf -- '- Run ./scripts/dev/status.sh for a quick repo snapshot.\n'
printf -- '- The curated handoff file is below.\n\n'

if [[ -f "$next_session" ]]; then
  cat "$next_session"
else
  printf 'Missing %s\n' "$next_session" >&2
  exit 1
fi
