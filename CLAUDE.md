# AgenticAI Setup

## Project Purpose

This is a Claude Code starter repo. It provides a working foundation for Claude Code agent projects, demonstrating proper setup of commands, agents, hooks, skills, and memory — all wired together so you can extend rather than build from scratch.

## Architecture

| Path | Purpose |
|---|---|
| `CLAUDE.md` | This file — primary instructions Claude reads every session |
| `.claude/settings.json` | Hooks config, pre-approved tools, MCP servers, env vars |
| `.claude/settings.local.json` | Local overrides (gitignored — API keys, personal config) |
| `.claude/commands/` | Slash commands: `/status`, `/plan`, `/commit`, `/summarize-session` |
| `.claude/agents/` | Subagents: `planner`, `reviewer`, `memory-writer` |
| `.claude/hooks/` | Scripts run automatically on tool events |
| `.claude/hooks_info/` | Documentation for the hook system |
| `.claude/skills/` | Model-invoked skills that auto-activate on relevant prompts |
| `context/` | Domain knowledge files Claude reads as background |
| `MEMORY.md` | Memory index — one-page, printed at session start via hook |
| `memory/` | Individual memory entries, one file per topic |

See `context/architecture.md` for deeper system design notes.

## Key Behaviors

- **Always check `MEMORY.md` first** — prior decisions and gotchas are there
- **Run `/plan <task>` before implementing** anything non-trivial
- **Commit frequently** with `/commit`
- **End sessions** with `/summarize-session` to capture learnings
- **Do not take large actions** without a plan — ask first if uncertain

## Memory Usage

Memory is a flat-file system in `memory/`, indexed by `MEMORY.md`.

1. At session start the SessionStart hook prints the `MEMORY.md` index automatically
2. For detail on a topic, read `memory/<topic>.md`
3. To write a new memory, use `/summarize-session` or spawn the `memory-writer` agent
4. Never delete existing entries — append only, with dates

## Commands Available

| Command | What it does |
|---|---|
| `/status` | Done / in-progress / blocked / next report |
| `/plan <task>` | Read-only exploration + structured implementation plan |
| `/commit` | Stage changes and create a conventional commit |
| `/summarize-session` | Write session learnings to memory files |

## Agents Available

| Agent | Role |
|---|---|
| `planner` | Read-only architect — explores codebase, produces plans, no writes |
| `reviewer` | Code reviewer — confidence-scored, only reports issues at 80+ |
| `memory-writer` | Writes structured, dated entries to `memory/` and updates `MEMORY.md` |

## Context Files

Read these when relevant to the task:

| File | When to read |
|---|---|
| `context/architecture.md` | System design decisions, component roles |
| `context/conventions.md` | Naming conventions, code patterns, anti-patterns |
| `context/glossary.md` | Project-specific terminology |

## What NOT to Do

- Do not hardcode API keys or secrets anywhere in the repo
- Do not commit `.env` or `.claude/settings.local.json`
- Do not take large destructive actions without confirming with the user
- Do not skip the `MEMORY.md` check at session start
- Do not start implementing without running `/plan` first for non-trivial tasks
