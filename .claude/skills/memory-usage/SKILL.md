---
name: memory-usage
description: Use this skill when the user asks to "remember something", "check memory", "what do we know about X", "has this been decided before", "look up prior decisions", "update the notes", or "save this". Guides correct reading and writing of the project memory system.
version: 1.0.0
---

# Memory System Usage

The project uses a flat-file memory system. All memory lives in `memory/`, indexed by `MEMORY.md` at the project root.

## Reading Memory

1. Read `MEMORY.md` — this is the index of all topics
2. Find the relevant topic file in `memory/<topic>.md`
3. Read the file for prior decisions and context

The `SessionStart` hook prints `MEMORY.md` automatically at the start of every session, so you typically start oriented.

## Writing Memory

For reliable structured writes, use the `memory-writer` agent:
> "Use memory-writer to save [this decision / learning]"

Or write manually following this format:

**File:** `memory/<topic>.md`  
**Format for each entry:**
```markdown
### YYYY-MM-DD — [Brief title]
[2-4 sentences: what was decided, why, and what to avoid.]
```

After creating a new file, add it to `MEMORY.md`:
```markdown
| `memory/topic.md` | Short description of what this covers |
```

## Rules

- **Append only** — never delete existing entries
- **Date every entry** in YYYY-MM-DD format
- **One topic per file** — split if a file starts covering two distinct concerns
- **Keep it scannable** — entries should be 2-4 sentences, not paragraphs
- **Index every file** in `MEMORY.md`

## What is Worth Remembering

- Architecture and design decisions + the reasoning
- Conventions agreed on during a session
- Gotchas, bugs, or surprises that cost time
- Things explicitly rejected and why

## What is NOT Worth Remembering

- In-progress work (use git)
- Things already in `context/` files
- Ephemeral debugging steps
- Anything derivable from reading the current code
