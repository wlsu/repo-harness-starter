# Repo Harness Starter

Reusable starter for making repositories more agent-legible and easier to operate with coding agents (Codex, Claude Code and others).

## What It Installs

- a short repo `AGENTS.md`, plus a `CLAUDE.md` that imports it
- session memory docs under `docs/`
- a task-contract template
- lightweight `resume`, `status`, and `doctor` harness scripts

## Files In This Repo

- `bin/init-harness`: bootstrap script that installs the starter into a target repo
- `template/`: the files stamped into each target repo
- `scripts/validate.sh`: local smoke test used by CI

## Usage

Run from this repository:

```sh
bin/init-harness /path/to/repo
```

Or run it while your shell is inside a target repository:

```sh
/absolute/path/to/repo-harness-starter/bin/init-harness
```

## Validation

Run the repository self-check locally:

```sh
npm run validate
```

This syntax-checks the launcher, bootstraps a temporary git repo, and verifies the generated harness with `doctor.sh`.

## Safe Defaults

- existing files are skipped by default
- existing `package.json` scripts named `resume`, `status`, or `doctor` are skipped by default
- use `--force` only when you want to overwrite generated files or those script entries

## Typical Flow After Install

```sh
./scripts/dev/doctor.sh
./scripts/dev/status.sh
./scripts/dev/resume.sh
```

If the target repo has `package.json`, the starter also wires:

```sh
npm run doctor
npm run status
npm run resume
```

## Recommended Follow-Up

After bootstrapping a repo:

1. Edit `AGENTS.md` to describe the project-specific map and commands.
2. Fill in `docs/next-session.md` with the current state and next milestone.
3. Replace generic placeholders in the docs.
4. Add richer deterministic checks as the project matures.
