# Coding Standards Policy

Project conventions and technology-specific standards take precedence when documented and safe. Read `.harness/project/coding-standards.md` and inspect nearby code before changing implementation.

- Use clear names, cohesive units, and the simplest maintainable design.
- Follow established organization, formatting, dependency, and error-handling patterns; do not introduce unrelated refactors.
- Validate untrusted input at appropriate boundaries; protect secrets and sensitive data; apply least privilege.
- Make failures observable using existing logging conventions without leaking sensitive information.
- Document public behavior, non-obvious decisions, operational requirements, and changed workflows.
- Add dependencies only when justified; preserve lockfiles and existing configuration practices.
- Do not silently reinterpret unknown project conventions; state assumptions and ask when consequential.
