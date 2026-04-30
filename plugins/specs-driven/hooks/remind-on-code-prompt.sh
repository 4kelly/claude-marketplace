#!/usr/bin/env bash
# UserPromptSubmit. If the prompt looks like a behavior-change request, remind
# Claude to consult specs/index.md and write/update a spec first. Once per session.
set -euo pipefail

input=$(cat)
prompt=$(printf '%s' "$input" | jq -r '.prompt // empty')
session_id=$(printf '%s' "$input" | jq -r '.session_id // "unknown"')

[[ -z "$prompt" ]] && exit 0

# Behavior-change verbs. Word-boundary, case-insensitive.
if ! printf '%s' "$prompt" | grep -iqE '\b(add|implement|build|create|change|introduce|support|enable|allow|remove|deprecate|refactor|rename|migrate)\b'; then
  exit 0
fi

flag="/tmp/claude-specs-prompt-reminder-${session_id}"
[[ -f "$flag" ]] && exit 0
touch "$flag"

# UserPromptSubmit: stdout on exit 0 is appended to the prompt context.
echo "Reminder (specs-driven): this looks like a spec-bearing change. Read \`specs/index.md\` first to find relevant features. Update or write a spec before coding, then derive tests from it."
