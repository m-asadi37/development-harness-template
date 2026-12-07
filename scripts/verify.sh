#!/bin/sh
set -eu

root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
if [ -d "$root/.harness" ]; then
  harness=$root/.harness
  project_context=$root/.harness/project
elif [ "$(basename -- "$root")" = ".harness" ]; then
  harness=$root
  project_context=$root/project
else
  harness=$root
  project_context=$root/.project
fi
failures=0

check_file() {
  if [ -f "$1" ]; then
    echo "OK file: $1"
  else
    echo "MISSING file: $1"
    failures=$((failures + 1))
  fi
}

check_dir() {
  if [ -d "$1" ]; then
    echo "OK directory: $1"
  else
    echo "MISSING directory: $1"
    failures=$((failures + 1))
  fi
}

check_file "$harness/AGENTS.md"
check_file "$harness/README.md"
check_file "$harness/.harness-version"
for directory in templates templates/project-context policies skills prompts scripts examples; do
  check_dir "$harness/$directory"
done

for file in \
  templates/project-context/business-context.md \
  templates/project-context/architecture.md \
  templates/project-context/codebase-guide.md \
  templates/project-context/database-schema.md \
  templates/project-context/technology-stack.md \
  templates/project-context/coding-standards.md \
  templates/project-context/development-guide.md \
  templates/constitution.md templates/feature-spec.md templates/feature-design.md \
  templates/feature-tasks.md templates/test-plan.md \
  policies/development-workflow.md policies/tdd.md policies/coverage.md \
  policies/coding-standards.md policies/code-review.md \
  skills/README.md \
  prompts/initialize-project.md prompts/analyze-requirement.md \
  prompts/design-feature.md prompts/implement-task.md prompts/verify-feature.md \
  scripts/install.sh scripts/verify.sh examples/README.md; do
  check_file "$harness/$file"
done

if [ -f "$harness/.harness-version" ] && [ -n "$(tr -d '[:space:]' < "$harness/.harness-version")" ]; then
  echo "OK harness version: $(tr -d '[:space:]' < "$harness/.harness-version")"
else
  echo "MISSING or empty harness version"
  failures=$((failures + 1))
fi

# Validate local path references in the root instructions (Markdown links and inline code paths).
if [ -f "$harness/AGENTS.md" ]; then
  references=$(grep -oE '(policies|templates|skills|prompts|examples)/[A-Za-z0-9._/-]+\.md' "$harness/AGENTS.md" || true)
  for reference in $references; do
    if [ -f "$harness/$reference" ]; then
      echo "OK AGENTS.md reference: $harness/$reference"
    else
      echo "BROKEN AGENTS.md reference: $harness/$reference"
      failures=$((failures + 1))
    fi
  done
fi

# An installed project is considered initialized only after this marker is created
# by the project owner/agent following review of all context files.
if [ -f "$project_context/.initialized" ]; then
  for file in business-context.md architecture.md codebase-guide.md database-schema.md technology-stack.md coding-standards.md development-guide.md; do
    check_file "$project_context/$file"
  done
  if [ -f "$project_context/development-guide.md" ] &&
     grep -qi 'coverage.*not configured\|not configured.*coverage' "$project_context/development-guide.md"; then
    echo "OK coverage explicitly marked not configured"
  elif [ -f "$project_context/development-guide.md" ] &&
        grep -qi 'coverage' "$project_context/development-guide.md" &&
        grep -qiE 'coverage.*(configured|tool|command|threshold)|((configured|tool|command|threshold).*coverage)' "$project_context/development-guide.md"; then
    echo "OK coverage setup documented"
  else
    echo "MISSING explicit coverage configuration status in $project_context/development-guide.md"
    failures=$((failures + 1))
  fi
elif [ -d "$project_context" ]; then
  echo "Project context is not marked initialized; context-file checks skipped."
fi

if [ "$failures" -gt 0 ]; then
  echo "Verification failed: $failures issue(s)."
  exit 1
fi
echo "Verification passed."
