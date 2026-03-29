# Dev Harness Runbook

## Goal

Provide a stable entrypoint for agents and humans so new sessions do not begin with ad hoc exploration.

## Standard Start

1. Run `./scripts/dev/resume.sh`
2. Run `./scripts/dev/doctor.sh`
3. Run `./scripts/dev/status.sh`
4. Read `docs/next-session.md`

If the repo exposes package scripts, the `npm run` equivalents are fine.

## Maintenance Rules

- keep `AGENTS.md` short and map-like
- keep deeper repo knowledge in `docs/`
- prefer adding deterministic scripts over documenting long manual steps
- update `docs/next-session.md` at the end of meaningful milestones
- record blockers and lessons when the team learns something operationally important
