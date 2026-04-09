# Hooks Reference

Hook scripts live in `.claude/hooks/` and are registered in `.claude/settings.json`.
They run automatically — the user never has to invoke them manually.

---

## Active Hooks

### SessionStart → `hooks/session-start.sh`

Runs once when Claude Code opens this project.

**What it does:**
- Prints the `MEMORY.md` index so Claude orients to prior decisions immediately
- Prints the current git branch and last 5 commits
- Lists available commands and agents

**Cannot block** tool execution (SessionStart is informational only).

---

### PreToolUse (Bash) → `hooks/pre-tool-use.sh`

Runs before every `Bash` tool call.

**What it does:**
- **BLOCKS** `rm -rf` in all common flag orderings — outputs `{"decision":"deny",...}` to stderr and exits 2
- No other Bash restrictions currently active

---

### PreToolUse (Write / Edit / MultiEdit) → `hooks/pre-tool-use.sh`

Runs before every file write or edit.

**What it does:**
- **WARNS** when editing `.env` files — outputs `{"systemMessage":"..."}` to stdout
- **INFORMS** when editing `settings.local.json` — reminds Claude it is gitignored

---

### PostToolUse (Write / Edit / MultiEdit) → `hooks/post-tool-use.sh`

Runs after every successful file write or edit.

**What it does:**
- Appends `timestamp  tool_name  file_path` to `.claude/session-changes.log`
- The log is gitignored — it's a runtime audit trail, not a source file

---

## Hook Input Format (stdin JSON)

```json
{
  "session_id": "abc-123",
  "transcript_path": "/path/to/transcript.jsonl",
  "cwd": "/path/to/project",
  "hook_event_name": "PreToolUse",
  "tool_name": "Bash",
  "tool_input": {
    "command": "rm -rf /tmp/test"
  }
}
```

---

## Hook Output Formats

**Block a tool call** (PreToolUse only) — write to stderr, exit 2:
```json
{"decision": "deny", "reason": "Human-readable explanation shown to Claude"}
```

**Inject a system message** (PreToolUse or PostToolUse) — write to stdout, exit 0:
```json
{"systemMessage": "Message Claude will see before or after the tool runs"}
```

**No-op** — exit 0 with no output. Hook ran, nothing happened.

---

## Environment Variables Available in Hooks

| Variable | Description |
|---|---|
| `$CLAUDE_PROJECT_DIR` | Absolute path to the project root |
| `$CLAUDE_ENV_FILE` | (SessionStart only) Append `export VAR=val` here to set env vars for the session |
| `$CLAUDE_CODE_REMOTE` | Set if running in a remote/headless context |

---

## All Hook Event Types

| Event | When it fires | Can block? |
|---|---|---|
| `SessionStart` | Session opens | No |
| `PreToolUse` | Before any tool runs | Yes (exit 2) |
| `PostToolUse` | After any tool completes | No |
| `Stop` | Claude is about to stop responding | Yes (exit 2) |
| `SubagentStop` | A subagent is about to stop | Yes (exit 2) |
| `UserPromptSubmit` | User sends a message | Yes (exit 2) |
| `PreCompact` | Before context compaction | No |

---

## Adding a New Hook

1. Create a script in `.claude/hooks/your-hook.sh`
2. Make it executable: `chmod +x .claude/hooks/your-hook.sh`
3. Add it to `.claude/settings.json` under the appropriate event key
4. Document it in this file
5. Restart Claude Code — hooks are loaded at session start

---

## Troubleshooting

**Hook not running:**
- Check that the script is executable (`ls -la .claude/hooks/`)
- Check that the path in `settings.json` uses `$CLAUDE_PROJECT_DIR` (not a hardcoded path)
- Restart Claude Code after any settings.json change

**Hook blocking unexpectedly:**
- Check stderr output — the `reason` field explains what matched
- Add `set -x` to the top of the script temporarily to trace execution

**jq not found:**
- Install with `brew install jq` (macOS) or `apt install jq` (Linux)
- Hooks that use `jq` will fail silently if it's not installed
