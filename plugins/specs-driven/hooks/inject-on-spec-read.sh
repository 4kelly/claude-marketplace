#!/usr/bin/env bash
# PreToolUse on Read|Write|Edit. If the target is a spec file, inject a
# pointer to the spec-authoring skill — once per session.
set -euo pipefail

input=$(cat)
file_path=$(printf '%s' "$input" | jq -r '.tool_input.file_path // empty')
session_id=$(printf '%s' "$input" | jq -r '.session_id // "unknown"')

[[ -z "$file_path" ]] && exit 0

is_spec=0
case "$file_path" in
  *.feature) is_spec=1 ;;
  */specs/*|*/specs) is_spec=1 ;;
esac
[[ $is_spec -eq 0 ]] && exit 0

# Track that specs were touched this session (drift detection in Stop hook).
touch "/tmp/claude-specs-touched-${session_id}" 2>/dev/null || true

flag="/tmp/claude-specs-skill-loaded-${session_id}"
[[ -f "$flag" ]] && exit 0
touch "$flag"

cat <<'JSON'
{
  "hookSpecificOutput": {
    "hookEventName": "PreToolUse",
    "additionalContext": "Spec work detected. Load the `spec-authoring` skill from the specs-driven plugin. Read `specs/index.md` first as the catalog; drill into individual .feature files only as needed. Update index.md whenever a spec is added, renamed, or removed."
  }
}
JSON
