# Test-Driven Development Policy

For behavior changes, use the mandatory RED-GREEN-REFACTOR cycle, adapting to the project's actual test tools and conventions.

## RED

- Write a focused test before implementation.
- Run it and confirm it fails for the expected reason (not a syntax, setup, or unrelated failure).

## GREEN

- Implement the minimum change that makes the test pass.
- Run the focused test and confirm it passes.

## REFACTOR

- Improve clarity and design without changing intended behavior.
- Keep relevant tests passing; avoid unrelated changes.

## Expectations

- **Unit tests:** Cover meaningful behavior and boundaries of isolated units, especially decisions and business rules.
- **Integration tests:** Exercise important interactions at real component or system boundaries; do not replace all boundary tests with mocks.
- **Regression tests:** For a defect, reproduce the reported failure first and retain a test that prevents its recurrence.
- **Mocking:** Mock external or nondeterministic boundaries when needed. Prefer real collaborators for ordinary deterministic behavior; avoid tests that merely assert implementation details or mirror the implementation.
- **Names:** Describe behavior and condition in the project's established style. Names should make failures understandable.
- Choose test scope proportionately: add the narrowest useful test and any integration/regression coverage needed for risk.
- Do not force a particular framework. Inspect existing tooling and commands first.

If a test cannot reasonably be written first (for example, a constrained external system), explain why, add the strongest feasible verification, and record the limitation.
