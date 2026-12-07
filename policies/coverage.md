# Testing Coverage Policy

Measure coverage using tools appropriate to the actual project stack and existing configuration. Examples include JaCoCo (Java), Vitest or Jest coverage (JavaScript/TypeScript), and Coverage.py (Python); these are examples, not requirements.

## Thresholds

These are initial recommendations, to be agreed and tailored per project:

- Line coverage: **80%**
- Branch coverage: **70%**
- Critical business logic: **90%**

Inspect existing configuration and baseline before proposing changes. Do not reduce existing thresholds. If tools or thresholds are absent, report that explicitly; initialization must inspect current tooling before configuring coverage. Add coverage tooling only with project-owner approval and without disrupting existing configuration.

Do not exclude important business logic to improve reported numbers. Any justified exclusions must be narrow, documented, and reviewable. Report coverage failures explicitly, including the measured value, threshold, scope, and reason.

Coverage measures which code executed, not whether assertions are meaningful or tests are high quality. Review test quality separately.
