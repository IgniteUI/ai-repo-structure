#!/usr/bin/env bash
set -euo pipefail

# Paths below are relative to the repo root, four levels up from this script.
cd "$(dirname "${BASH_SOURCE[0]}")/../../../.."

required_files=(
  "README.md"
  "LEARN.md"
  "CLAUDE.md"
  "AGENTS.md"
  "CONTRIBUTING.md"
  ".github/copilot-instructions.md"
  ".claude/settings.json"
  ".codex/hooks.json"
)

missing=0

for file in "${required_files[@]}"; do
  if [ ! -e "$file" ]; then
    echo "MISSING: $file"
    missing=1
  else
    echo "OK: $file"
  fi
done

# Repo convention: the AGENTS.md format has no required sections, but this repo requires these.
agents_file="AGENTS.md"
required_agents_patterns=(
  '^## Commands$'
  '^- Install:'
  '^- Dev:'
  '^- Test:'
  '^- Lint:'
)
required_agents_labels=(
  "AGENTS.md section: Commands"
  "AGENTS.md command: Install"
  "AGENTS.md command: Dev"
  "AGENTS.md command: Test"
  "AGENTS.md command: Lint"
)

for i in "${!required_agents_patterns[@]}"; do
  pattern="${required_agents_patterns[$i]}"
  label="${required_agents_labels[$i]}"

  if grep -Eq "$pattern" "$agents_file"; then
    echo "OK: $label"
  else
    echo "MISSING: $label"
    missing=1
  fi
done

# docs/ publishes the landing page from src/, so the copies must stay identical.
for file in index.html styles.css app.js; do
  if cmp -s "src/$file" "docs/$file"; then
    echo "OK: docs/$file matches src/$file"
  elif [ -e "src/$file" ] && [ -e "docs/$file" ]; then
    echo "DIFFERS: docs/$file does not match src/$file"
    missing=1
  else
    for copy in "src/$file" "docs/$file"; do
      [ -e "$copy" ] || echo "MISSING: $copy"
    done
    missing=1
  fi
done

exit "$missing"
