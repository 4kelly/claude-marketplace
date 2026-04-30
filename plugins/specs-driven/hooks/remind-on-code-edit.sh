#!/usr/bin/env bash
# PostToolUse on Edit|Write. After a source-file modification, remind that the
# corresponding spec may need updating. Skips specs, tests, configs, docs.
# Once per session.
set -euo pipefail

input=$(cat)
file_path=$(printf '%s' "$input" | jq -r '.tool_input.file_path // empty')
session_id=$(printf '%s' "$input" | jq -r '.session_id // "unknown"')

[[ -z "$file_path" ]] && exit 0

# Skip non-source paths.
case "$file_path" in
  *.feature) exit 0 ;;
  */specs/*) exit 0 ;;
  */test_*.py|*_test.py|*/tests/*|*/__tests__/*) exit 0 ;;
  *.test.ts|*.test.tsx|*.test.js|*.test.jsx) exit 0 ;;
  *.spec.ts|*.spec.tsx|*.spec.js|*.spec.jsx) exit 0 ;;
  *.md|*.txt|*.json|*.yaml|*.yml|*.toml|*.lock|*.ini|*.cfg) exit 0 ;;
  *.py|*.ts|*.tsx|*.js|*.jsx|*.go|*.rs|*.java|*.kt|*.rb|*.php|*.cs|*.swift|*.scala) ;;
  *) exit 0 ;;
esac

# Track that source was edited this session (used by Stop hook).
touch "/tmp/claude-specs-source-edited-${session_id}" 2>/dev/null || true

flag="/tmp/claude-specs-edit-reminder-${session_id}"
[[ -f "$flag" ]] && exit 0
touch "$flag"

cat <<JSON
{
  "hookSpecificOutput": {
    "hookEventName": "PostToolUse",
    "additionalContext": "Source file edited: ${file_path}. If product behavior changed, the corresponding spec under \`specs/\` may need updating — consult \`specs/index.md\`."
  }
}
JSON
