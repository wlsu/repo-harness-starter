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
- `docs/templates/agent-task.md`: optional task template for larger work
- `scripts/dev`: repo harness entrypoints

## Working Rules

- Prefer deterministic checks over manual spot checks.
- Ask only about material ambiguity in behavior, scope, data or architecture; otherwise proceed and state the assumptions you made.
- For larger or multi-session work, `docs/templates/agent-task.md` is an optional task template; small changes need no task record.
- Update `docs/task-board.md`, `docs/blockers.md`, and `docs/lessons-learned.md` when repo operating knowledge changes.
- Git: after verified changes, commit only the task's files and push to the default branch; never force-push or rewrite pushed history.
