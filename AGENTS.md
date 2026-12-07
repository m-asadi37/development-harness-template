# Development Harness Instructions

This repository uses a lightweight, manually controlled development harness. It standardizes how contributors and AI coding agents understand, design, implement, test, and review changes; it does not authorize autonomous implementation.

## Before work

1. Read this file and relevant project context. In an installed project, context is under `.harness/project/`; in this template repository, use `.project/` if present. Treat confirmed project facts as evidence, not assumptions. If context is missing or unclear, inspect the repository and ask before making consequential assumptions.
2. Select relevant community skills when installed; see `.harness/skills/README.md` in an installed project or `skills/README.md` in this template repository. Skills supplement, never replace, project instructions or human judgment.

## Workflow and quality

Follow `.harness/policies/development-workflow.md` in an installed project, or `policies/development-workflow.md` in this template repository. Obtain human approval of significant feature specifications and designs before implementation. Apply the mandatory RED-GREEN-REFACTOR cycle in the corresponding `policies/tdd.md`; follow the corresponding `policies/coverage.md` without weakening existing thresholds. Adapt commands and test types to the actual project stack.

## Documentation and completion

Update affected project context and development documentation when verified project facts, workflows, interfaces, or architecture change. Before reporting completion, run appropriate tests and verification, assess acceptance criteria and coverage, and review the diff using the corresponding `policies/code-review.md`. Report checks not run, failures, coverage results, assumptions, and remaining work honestly. Never claim verification without evidence.
