# Example Usage

## Initialize an existing project

```sh
/path/to/project-development-harness/scripts/install.sh /path/to/my-project
cd /path/to/my-project
```

Open the project in Codex or OpenCode and ask the agent to read the installed `AGENTS.md` and `.harness/prompts/initialize-project.md`, inspect only, then summarize proposed `.harness/project/` documents and questions. Review generated context for accuracy before feature work.

## Develop a feature

1. Ask the agent to follow `.harness/prompts/analyze-requirement.md`; answer open questions.
2. Review a feature spec and proposed design/tasks from `.harness/prompts/design-feature.md`.
3. Approve significant scope and design explicitly.
4. Ask it to follow `.harness/prompts/implement-task.md` for one approved task at a time.
5. Use `.harness/prompts/verify-feature.md` to check evidence and acceptance criteria.

Prompts guide manual work; they do not grant approval or invoke automatic agents.
