# Project Development Harness

A lightweight, manually controlled workflow for developers and AI coding agents. It works across technology stacks and provides shared instructions, policies, prompts, and templates. Installed harness files and project facts live together in `.harness/`.

## Install

From this repository (all harness files are installed under `.harness/`):

```sh
./scripts/install.sh /path/to/project
```

The installer adds only missing files and never overwrites existing files. It creates a small root `AGENTS.md` entrypoint if absent; an existing root file is preserved, so review it and add/merge the harness guidance manually if needed. Then open the target project in Codex or OpenCode and ask:

> Initialize this project using `.harness/prompts/initialize-project.md`. Follow the repository AGENTS.md. Inspect first; do not modify application source code. Ask me before changing configurations or making consequential assumptions.

Initialization writes confirmed findings and explicit unknowns to `.harness/project/`, adapts or creates project instructions only with human review, and checks existing test and coverage tooling before recommending configuration.

## Use with agents

Codex and OpenCode both recognize root `AGENTS.md`. Codex discovers repository skills under `.agents/skills/`; OpenCode supports `.agents/skills/` as a compatibility source in addition to `.opencode/skills/`. Community skills are installed separately; see `.harness/skills/README.md` after installation. Skill support and invocation differ by agent and version, so use the documented native instructions and retain the prompts as fallback.

## Develop a feature

Use the prompts in order as needed: `.harness/prompts/analyze-requirement.md`, `.harness/prompts/design-feature.md`, `.harness/prompts/implement-task.md`, and `.harness/prompts/verify-feature.md`. Keep artifacts in a project-appropriate location (for example, `docs/features/<feature>/`). Review the specification and design; get human approval before implementation of significant features. Work in small tasks with RED-GREEN-REFACTOR, run relevant tests, check coverage, review acceptance criteria, and update docs.

## TDD and coverage

The TDD policy requires a test to fail for the expected reason before implementing the minimum change, followed by refactoring with tests green. Coverage defaults (80% line, 70% branch, 90% critical business logic) are recommendations, not universal mandates. Preserve existing thresholds; document any coverage failure. Coverage indicates execution, not test quality. See `.harness/policies/tdd.md` and `.harness/policies/coverage.md`.

## Verify and update

Run `./scripts/verify.sh` from this repository, or `.harness/scripts/verify.sh` from an installed project. It checks harness files and, when `.harness/project/` exists, initialization and explicit coverage status. Update by reviewing the new harness version and diff, backing up project-specific edits, then installing; the installer will preserve existing files, so reconcile updates deliberately.

No application build system or external dependency is required by the harness scripts.
