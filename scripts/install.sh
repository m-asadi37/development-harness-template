#!/bin/sh
set -eu

usage() {
  echo "Usage: $0 TARGET_PROJECT_DIRECTORY" >&2
  exit 2
}

[ "$#" -eq 1 ] || usage

source_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
target_dir=$1

path_exists() {
  [ -e "$1" ] || [ -L "$1" ]
}

if [ ! -d "$target_dir" ]; then
  echo "Target directory does not exist: $target_dir" >&2
  exit 1
fi
target_dir=$(CDPATH= cd -- "$target_dir" && pwd)
harness_dir=$target_dir/.harness
mkdir -p "$harness_dir"

copy_missing_tree() {
  src=$1
  dest=$2
  mkdir -p "$dest"
  find "$src" -type f -print | while IFS= read -r file; do
    relative=${file#"$src"/}
    destination=$dest/$relative
    if ! path_exists "$destination"; then
      mkdir -p "$(dirname -- "$destination")"
      cp "$file" "$destination"
      echo "Added $destination"
    fi
  done
}

for directory in templates policies skills prompts examples scripts; do
  copy_missing_tree "$source_dir/$directory" "$harness_dir/$directory"
done

if ! path_exists "$harness_dir/README.md"; then
  cp "$source_dir/README.md" "$harness_dir/README.md"
  echo "Added $harness_dir/README.md"
else
  echo "Preserved existing $harness_dir/README.md"
fi

if ! path_exists "$harness_dir/AGENTS.md"; then
  cp "$source_dir/AGENTS.md" "$harness_dir/AGENTS.md"
  echo "Added $harness_dir/AGENTS.md"
else
  echo "Preserved existing $harness_dir/AGENTS.md"
fi

if ! path_exists "$harness_dir/.harness-version"; then
  cp "$source_dir/.harness-version" "$harness_dir/.harness-version"
  echo "Recorded harness version $(cat "$source_dir/.harness-version")"
else
  echo "Preserved existing $harness_dir/.harness-version; compare with $(cat "$source_dir/.harness-version") before updating."
fi

if ! path_exists "$target_dir/AGENTS.md"; then
  cat > "$target_dir/AGENTS.md" <<'EOF'
# Project Instructions

Read and follow `.harness/AGENTS.md` for the development harness workflow.
EOF
  echo "Added $target_dir/AGENTS.md"
else
  echo "Preserved existing $target_dir/AGENTS.md (review and merge harness guidance if needed)."
fi

mkdir -p "$harness_dir/project"
if ! path_exists "$harness_dir/project/README.md"; then
  cat > "$harness_dir/project/README.md" <<'EOF'
# Project Context

Project-specific context is not initialized yet. Use `.harness/prompts/initialize-project.md` with your coding agent. Do not mark the project initialized until the seven context documents are reviewed.
EOF
fi

echo
echo "Harness installed without overwriting existing files."
echo "Next: review AGENTS.md, open this project with Codex or OpenCode, and follow .harness/prompts/initialize-project.md."
