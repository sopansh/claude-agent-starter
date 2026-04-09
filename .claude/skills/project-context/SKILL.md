---
name: project-context
description: Use this skill when the user asks about "how this project is set up", "where things are", "what commands are available", "the project structure", "what is this repo", or "how do I get started". Provides orientation to the AgenticAI Setup starter repo.
version: 1.0.0
---

# Project Context: AgenticAI Setup

This is a Claude Code starter repo. Its purpose is to provide a wired-up foundation for Claude Code agent projects so you can extend it rather than build from scratch.

## Key Locations

| Path | Purpose |
|---|---|
| `CLAUDE.md` | Primary instructions Claude reads every session |
| `.claude/settings.json` | Hooks, pre-approved tools, MCP servers, env vars |
| `.claude/settings.local.json` | Local-only overrides (gitignored) |
| `.claude/commands/` | Slash commands (type `/name` to invoke) |
| `.claude/agents/` | Subagent definitions (spawned by Claude automatically or on request) |
| `.claude/hooks/` | Scripts that run on tool events |
| `.claude/hooks_info/` | Documentation for the hook system |
| `.claude/skills/` | Model-invoked skills that auto-activate on relevant prompts |
| `context/` | Domain knowledge files |
| `MEMORY.md` | Memory index — printed at session start |
| `memory/` | Individual memory files, one per topic |

## Available Commands

| Command | What it does |
|---|---|
| `/status` | Done / in-progress / blocked / next steps report |
| `/plan <task>` | Read-only exploration + structured plan before coding |
| `/commit` | Stage changes and create a well-formed commit |
| `/summarize-session` | Write session learnings to memory files |

## Available Agents

| Agent | When to use |
|---|---|
| `planner` | Design tasks, architecture questions, "how should I…" |
| `reviewer` | Review code changes for bugs and issues |
| `memory-writer` | Save decisions or learnings to the memory system |

## Active Hooks

| Hook | Trigger | Effect |
|---|---|---|
| `session-start.sh` | Session opens | Prints MEMORY.md + git log |
| `pre-tool-use.sh` | Before Bash/Write/Edit | Blocks `rm -rf`, warns on `.env` edits |
| `post-tool-use.sh` | After Write/Edit | Logs changes to `session-changes.log` |

## Recommended Session Workflow

1. Session opens → hook prints MEMORY.md + git context automatically
2. Run `/status` to see current state
3. Run `/plan <task>` before implementing anything non-trivial
4. Implement the plan
5. Run `/commit` to capture changes
6. Run `/summarize-session` to write learnings to memory
