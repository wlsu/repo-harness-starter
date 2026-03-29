#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

echo "== Validate =="
node --check "$repo_root/bin/init-harness"

git -C "$tmp_dir" init >/dev/null
cat >"$tmp_dir/package.json" <<'EOF'
{
  "name": "demo-harness-target",
  "private": true
}
EOF

"$repo_root/bin/init-harness" "$tmp_dir" >/dev/null
tmp_repo_root="$(cd "$tmp_dir" && pwd)"

bash "$tmp_repo_root/scripts/dev/doctor.sh" >/dev/null

node <<EOF
const fs = require('node:fs');
const packageJson = JSON.parse(fs.readFileSync('${tmp_repo_root}/package.json', 'utf8'));
for (const key of ['resume', 'status', 'doctor']) {
  if (!packageJson.scripts?.[key]) {
    throw new Error(\`missing script \${key}\`);
  }
}
EOF

echo "Validation passed."
