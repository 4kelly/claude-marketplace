#!/usr/bin/env bash
# Stop. End-of-turn drift check: if source files were edited but no specs were
# touched, surface a single nudge. Once per session.
set -euo pipefail

input=$(cat)
session_id=$(printf '%s' "$input" | jq -r '.session_id // "unknown"')

source_edited="/tmp/claude-specs-source-edited-${session_id}"
specs_touched="/tmp/claude-specs-touched-${session_id}"
nudge_fired="/tmp/claude-specs-stop-nudge-${session_id}"

[[ ! -f "$source_edited" ]] && exit 0
[[ -f "$specs_touched" ]] && exit 0
[[ -f "$nudge_fired" ]] && exit 0
touch "$nudge_fired"

# Stop hooks: emitting reason on stderr with exit 2 blocks stop and re-prompts
# the model. We don't want to block — just surface a soft note. Exit 0 with
# stdout; Claude Code surfaces this as a system message.
echo "specs-driven: turn ended with source changes but no specs touched. If product behavior changed, run /spec-sync to reconcile specs with code."
