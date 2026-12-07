# Community Skills and Specification Resources

Skills are optional focused aids; install only what the team wants and review upstream instructions before use. They do not replace this harness, project `AGENTS.md`, human approval, or manual control. Do not copy upstream implementations here. Upstream default branches change; the version entry below is a retrieval date, not a pinned release. For reproducibility, select and record a release tag or commit locally at installation.

Checked against upstream documentation: **2026-12-07**. Confirmed upstream support can change; compatibility here means upstream currently documents the mechanism, not guaranteed behavior for every agent version.

## Superpowers — obra/superpowers

- **Purpose:** `brainstorming` elicits intent and reviews design; `test-driven-development` guides red/green/refactor; `systematic-debugging` structures root-cause work; `verification-before-completion` requires evidence before completion claims; `writing-plans` breaks down approved work; `requesting-code-review` supports review.
- **Upstream:** https://github.com/obra/superpowers (MIT; inspect current license and project distribution rules before redistribution).
- **Install:** Follow upstream agent-specific instructions. Current README documents Codex CLI/app via its plugin marketplace and OpenCode via its dedicated installer instructions at `.opencode/INSTALL.md`. Installation is separate per harness.
- **Supported agents:** Upstream README lists Codex and OpenCode among many supported integrations. Actual availability depends on current agent/plugin version and install method.
- **Workflow use:** Brainstorm before spec; TDD while implementing; debugging when root cause is unclear; verification before completion; plans after design approval; review before final report. Superpowers includes additional workflows and may encourage autonomous/subagent features; do not use those if they conflict with this harness's manual-control requirement.
- **Version:** Upstream `main` reviewed 2026-12-07; no release/commit pinned here. Record installed tag or commit in the project.

## Matt Pocock Skills — mattpocock/skills

- **Purpose:** `grill-me` surfaces unresolved decisions through focused questions. `grill-with-docs` is an engineering alternative that maintains shared domain documentation; choose intentionally.
- **Upstream:** https://github.com/mattpocock/skills. Review the current repository license before copying or redistributing skills.
- **Install:** Upstream currently documents Codex plugin installation (`codex plugin marketplace add mattpocock/skills`, then `codex plugin add mattpocock-skills@mattpocock`) and `npx skills@latest add mattpocock/skills -a <agent>` for supported agents including OpenCode. In the interactive installer select `grill-me`; update using documented installer/plugin flow.
- **Supported agents:** Upstream README lists Codex and OpenCode via the skills installer. Plugin support may differ by agent.
- **Workflow use:** Invoke during requirement analysis/design to challenge assumptions; summarize resolved decisions in the spec. Do not treat questions as authorization to change scope.
- **Version:** Upstream `main` reviewed 2026-12-07; no release/commit pinned here. Record installed tag or commit.

## GitHub Spec Kit — github/spec-kit

- **Purpose:** Specification-driven development concepts and artifacts: constitution, specify, plan, tasks, analyze. This harness borrows the document flow, not the CLI or orchestration.
- **Upstream:** https://github.com/github/spec-kit (MIT).
- **Install:** Optional. Follow https://github.com/github/spec-kit and official docs; current upstream documents `uv tool install specify-cli`, then `specify init ... --integration <agent>`. This harness does not require the CLI. Review generated files and use only relevant concepts.
- **Supported agents:** Spec Kit publishes an integrations list; support depends on version/integration. Its current README distinguishes agent-specific invocation syntax. Do not assume commands shown for one agent work in another.
- **Workflow use:** Constitution for project principles; specify for requirements; plan/design and tasks after approval; analyze as a consistency check. Keep human review and TDD requirements from this harness.
- **Version:** Upstream `main` reviewed 2026-12-07; no release/commit pinned here. If adopted, pin CLI version and inspect generated artifacts.

## Native project skill discovery

- **Codex:** Repository skills are discovered from `.agents/skills/<skill-name>/SKILL.md`; each skill needs `name` and `description` frontmatter. See https://developers.openai.com/codex/skills/.
- **OpenCode:** Supports `.agents/skills/` as a compatibility source and `.opencode/skills/` natively; skill directories contain `SKILL.md` with `name` and `description`. See https://opencode.ai/docs/skills/.
- **Other agents:** Discovery paths and plugin formats vary. Use each agent's current documentation. Shared `AGENTS.md` is portable in some ecosystems but is not universal; adapt local instruction files as needed.

These paths are documented by the respective upstreams as reviewed on 2026-12-07. Harness installation does not install third-party code or imply any additional compatibility.
