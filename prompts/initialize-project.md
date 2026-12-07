# Initialize Project Context

Read the repository's root `AGENTS.md` and follow it. Read relevant harness policies from `.harness/policies/` as needed.

Inspect first and make no application source-code changes. Do not overwrite or replace existing instructions, documentation, or configuration. Ask the developer before creating or modifying coverage/build configuration or making other consequential changes.

## Inspect and document

1. Inspect the existing repository, its documentation, manifests, configuration, source code, and tests.
2. Identify the actual technology stack, including versions where evidence exists.
3. Analyze business concepts from available documentation and source code. **Never invent business rules.**
4. Analyze actual architecture and interactions; do not assume an architectural style.
5. Inspect database schemas and migrations, if present. Mark database context Not Applicable when appropriate.
6. Map codebase structure, entry points, important modules, and patterns.
7. Identify existing coding conventions, citing evidence.
8. Identify existing test frameworks, test commands, coverage tools, thresholds, and current configuration.
9. Generate the seven context documents from `.harness/templates/project-context/` under `.harness/project/`: business-context.md, architecture.md, codebase-guide.md, database-schema.md, technology-stack.md, coding-standards.md, development-guide.md. Preserve existing documents: propose changes rather than overwrite existing user content.
10. Generate or adapt project `AGENTS.md` only after reviewing existing instructions. Preserve them and ask for approval before modifying an existing file.
11. If coverage is absent, inspect tool suitability and propose (do not apply) a configuration with developer confirmation. Preserve all existing configuration and never reduce thresholds.
12. Report missing information and assumptions clearly. Mark statements as Confirmed, Assumption, Unknown, or Project decision, and cite evidence where practical.

If critical business, safety, data, or architectural information is missing, pause and ask the developer rather than guessing. Summarize evidence, files reviewed, proposed context outputs, existing tests/coverage setup, configuration changes needing approval, and unresolved questions.

After all seven context documents are complete and reviewed with the developer, create `.harness/project/.initialized` as an empty marker. Do not create this marker while context files are incomplete or awaiting review; `.harness/scripts/verify.sh` uses it to distinguish initialized projects from newly installed ones.
