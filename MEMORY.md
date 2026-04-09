# Memory Index

This file is the index of all project memory. It is printed automatically at every session start via the `SessionStart` hook, so Claude always begins oriented.

Individual memory entries live in `memory/` — one file per topic.

## Index

| File | Topic |
|---|---|
| *(no entries yet — add via `/summarize-session` or the `memory-writer` agent)* | |

---

## How to Use

- **Read this file** at session start for orientation (the hook does this automatically)
- **Read `memory/<topic>.md`** for detail on a specific topic
- **Add entries** using `/summarize-session` or by spawning the `memory-writer` agent
- **Never delete entries** — append only, with dates

## Memory Entry Format

Each `memory/*.md` file uses this structure:

```markdown
# [Topic Name]

> Append-only. Never delete entries.

## Decisions

### YYYY-MM-DD — [Brief title]
[2-4 sentences: what was decided, why, and what to avoid.]
```

When adding a new file, add a row to the Index table above.
