# __REPO_NAME__ Agent Map

Use the repo-level harness first. Do not improvise long shell sequences unless the harness is missing a needed step.

For a fresh session:

- run `./scripts/dev/resume.sh`
- if `package.json` includes harness scripts, `npm run resume` is equivalent
- then follow `docs/next-session.md`

## Primary Commands

- `./scripts/dev/doctor.sh`: verify the harness files are present and the repo is readable
- `./scripts/dev/status.sh`: quick snapshot of repo state and harness coverage
- `./scripts/dev/resume.sh`: print the current handoff and next-step guidance

If the repo uses `package.json`, wire these shell scripts to `resume`, `status`, and `doctor`.

## Repo Map

- `docs/next-session.md`: current handoff and recommended next task
- `docs/task-board.md`: active work and milestone tracking
- `docs/blockers.md`: active blockers and exit conditions
- `docs/lessons-learned.md`: root causes and prevention rules
- `docs/decision-log.md`: durable implementation and product decisions
- `docs/runbooks`: operator workflows
- `docs/templates/agent-task.md`: task-contract template for clarification-first execution
- `scripts/dev`: repo harness entrypoints

## Working Rules

- Prefer deterministic checks over manual spot checks.
- Start every new implementation task with a clarification phase before making code changes.
- Freeze an implementation contract before editing code.
- After the contract is confirmed, execute autonomously unless a true hard blocker appears.
- Update `docs/task-board.md`, `docs/blockers.md`, and `docs/lessons-learned.md` when repo operating knowledge changes.
