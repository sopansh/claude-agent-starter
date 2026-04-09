#!/bin/bash
# pre-tool-use.sh — PreToolUse hook
# Runs before Bash, Write, Edit, and MultiEdit tool calls.
# - Blocks dangerous rm -rf commands
# - Warns when editing .env or settings.local.json files
set -euo pipefail

INPUT=$(cat)
TOOL_NAME=$(echo "$INPUT" | jq -r '.tool_name // ""')

# ── BASH TOOL ────────────────────────────────────────────────────────────────
if [[ "$TOOL_NAME" == "Bash" ]]; then
  COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // ""')

  # Block rm -rf in all its common forms
  if echo "$COMMAND" | grep -qE 'rm\s+(-[a-zA-Z]*r[a-zA-Z]*f|-[a-zA-Z]*f[a-zA-Z]*r)\s'; then
    echo '{"decision":"deny","reason":"rm -rf blocked by pre-tool-use hook. Confirm the exact files to delete and use a safer approach, or ask the user to run this manually."}' >&2
    exit 2
  fi
fi

# ── FILE WRITE / EDIT TOOLS ───────────────────────────────────────────────────
if [[ "$TOOL_NAME" == "Write" || "$TOOL_NAME" == "Edit" || "$TOOL_NAME" == "MultiEdit" ]]; then
  FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // ""')

  # Warn on .env files
  if echo "$FILE_PATH" | grep -qE '(^|/)\.env($|\.)'; then
    echo '{"systemMessage":"WARNING: You are editing a .env file. Ensure no secrets are hardcoded and confirm this file is in .gitignore."}'
  fi

  # Inform on settings.local.json (stays local, never committed)
  if echo "$FILE_PATH" | grep -q 'settings\.local\.json'; then
    echo '{"systemMessage":"Note: settings.local.json is gitignored — any API keys or config added here remain local and will not be committed."}'
  fi
fi

exit 0
