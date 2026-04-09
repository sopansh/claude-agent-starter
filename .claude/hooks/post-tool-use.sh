#!/bin/bash
# post-tool-use.sh — PostToolUse hook
# Runs after Write, Edit, and MultiEdit tool calls.
# Appends a timestamped line to .claude/session-changes.log for audit purposes.
set -euo pipefail

INPUT=$(cat)
TOOL_NAME=$(echo "$INPUT" | jq -r '.tool_name // ""')
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // ""')

# Only log if there's a file path (Write/Edit tools always have one)
if [[ -n "$FILE_PATH" ]]; then
  LOGFILE="${CLAUDE_PROJECT_DIR:-$(pwd)}/.claude/session-changes.log"
  TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
  echo "$TIMESTAMP  $TOOL_NAME  $FILE_PATH" >> "$LOGFILE" 2>/dev/null || true
fi

exit 0
