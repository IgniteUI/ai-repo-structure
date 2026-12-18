#!/usr/bin/env bash
set -euo pipefail

# Usage: quickstart-check.sh <target-path> [--codex-only]
target="${1:-.}"

if [ ! -d "$target" ]; then
  echo "ERROR: target path does not exist: $target"
  exit 1
fi

must_have_paths=(
  "README.md"
  "AGENTS.md"
)

good_to_have_paths=(
  "CLAUDE.md"
  ".github/copilot-instructions.md"
  ".claude/rules"
  ".github/instructions"
)

optional_paths=(
  ".agents/skills"
  "skills"
)

missing_must_have=0

check_group() {
  local label="$1"
  shift

  echo "$label"
  for path in "$@"; do
    if [ -e "$target/$path" ]; then
      echo "OK: $path"
    else
      echo "MISSING: $path"
      if [ "$label" = "Must-have" ]; then
        missing_must_have=1
      fi
    fi
  done
  echo
}

echo "Checking target repo: $target"
echo

# Claude Code, Copilot, and Codex all read AGENTS.md, so it is the only must-have instruction file.
check_group "Must-have" "${must_have_paths[@]}"

if [ "${2:-}" = "--codex-only" ]; then
  # Codex scopes guidance with nested AGENTS.md files, not these files and folders.
  echo "Good-to-have"
  echo "SKIP: Claude and Copilot files and folders (Codex-only repo)"
  echo
else
  check_group "Good-to-have" "${good_to_have_paths[@]}"
fi
check_group "Optional" "${optional_paths[@]}"

if [ "$missing_must_have" -eq 0 ]; then
  echo "Basic adoption check passed."
else
  echo "Basic adoption check found missing must-have items."
fi

exit "$missing_must_have"
