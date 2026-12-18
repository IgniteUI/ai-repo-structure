#!/usr/bin/env bash
set -euo pipefail

# Consume hook input so the script behaves like a real sessionStart hook. Skip it in a terminal so a manual run does not wait.
[ -t 0 ] || cat >/dev/null || true

# Copilot reads sessionStart output only as JSON additionalContext, so wrap the shared check result.
result="$(bash "$(dirname "${BASH_SOURCE[0]}")/session-start-context.sh")"
escaped="$(printf '%s' "$result" | sed 's/\\/\\\\/g; s/"/\\"/g' | awk 'NR > 1 { printf "\\n" } { printf "%s", $0 }')"
printf '{"additionalContext":"%s"}\n' "$escaped"
