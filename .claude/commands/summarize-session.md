---
description: Write session learnings and decisions to memory files
allowed-tools: Read, Write, Edit, Glob
---

Review what happened in this session and capture anything worth remembering in future sessions.

## Process

1. Review recent conversation context — what was built, decided, or learned?
2. For each significant learning, find or create the right `memory/<topic>.md` file
3. Append a dated entry using this format:

```
### YYYY-MM-DD — [Brief title]
[2-4 sentences: what was decided, why, and what to avoid in the future.]
```

4. If you created a new `memory/` file, add it to the `MEMORY.md` index table

## What is worth remembering?

- Architecture or design decisions and the reasoning behind them
- Patterns established for this project
- Gotchas, bugs, or surprises that cost time to debug
- Things that were explicitly rejected and why
- Conventions agreed on during the session

## What is NOT worth remembering?

- In-progress work (that's what git is for)
- Things already documented in `context/` files
- Ephemeral debugging steps that led nowhere

Keep entries concise — future-you needs to scan these quickly, not read an essay.
