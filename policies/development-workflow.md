# Development Workflow

Use this workflow manually. The developer controls progression and may scale documentation to the task. Do not turn these steps into autonomous orchestration.

1. **Understand the task.** Restate the requested outcome, affected users, constraints, and definition of done.
2. **Load relevant project contexts.** Read root `AGENTS.md` and only relevant `.harness/project/` documents. Verify important claims against source, configuration, and tests.
3. **Analyze requirements.** Separate confirmed facts, assumptions, unknowns, functional needs, and quality attributes.
4. **Challenge assumptions and clarify ambiguities.** Ask focused questions where answers could change scope, architecture, safety, or acceptance.
5. **Write a feature specification.** Use `.harness/templates/feature-spec.md`; record open questions rather than inventing answers.
6. **Review architecture and design.** Use `.harness/templates/feature-design.md`; follow existing patterns and identify alternatives, risks, and impact.
7. **Break work into implementation tasks.** Use `.harness/templates/feature-tasks.md`; tasks should be small, testable, and trace to acceptance criteria.
8. **Obtain human approval.** Significant features require review and approval of specification, design, and scope before implementation. Clarifications and small maintenance changes may use proportionate review.
9. **Implement using TDD.** Follow `.harness/policies/tdd.md`, changing only the approved scope.
10. **Run relevant tests.** Use existing project commands and test layers appropriate to changed behavior.
11. **Verify coverage.** Follow `.harness/policies/coverage.md`; report thresholds, results, and any failures.
12. **Review code and acceptance criteria.** Apply `.harness/policies/code-review.md`; fix or disclose material findings.
13. **Update project documentation.** Update affected `.harness/project/` context, feature artifacts, and user/developer documentation when behavior or verified project facts change.
14. **Report completion.** List changes, verification evidence, unrun checks, limitations, and remaining questions. Never state that a check passed if it was not run.
