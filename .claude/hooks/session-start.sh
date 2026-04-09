#!/bin/bash
# session-start.sh — SessionStart hook
# Runs once when Claude Code opens this project.
# Prints MEMORY.md index + recent git log so Claude orients instantly.
set -euo pipefail

PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(pwd)}"

echo "=== AgenticAI Setup — Session Start ==="

# Print MEMORY.md index if it exists
if [[ -f "$PROJECT_DIR/MEMORY.md" ]]; then
  echo ""
  echo "--- Memory Index ---"
  cat "$PROJECT_DIR/MEMORY.md"
fi

# Print recent git context
if git -C "$PROJECT_DIR" rev-parse --git-dir >/dev/null 2>&1; then
  echo ""
  echo "--- Git Context ---"
  BRANCH=$(git -C "$PROJECT_DIR" branch --show-current 2>/dev/null || echo "unknown")
  echo "Branch: $BRANCH"
  git -C "$PROJECT_DIR" log --oneline -5 2>/dev/null || echo "(no commits yet)"
fi

echo ""
echo "Commands: /status  /plan <task>  /commit  /summarize-session"
echo "Agents:   planner  reviewer  memory-writer"
echo "========================================"

exit 0
