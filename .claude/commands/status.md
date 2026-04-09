---
description: Report current project status — what is done, in-progress, and blocked
allowed-tools: Read, Glob, Bash
---

Read `MEMORY.md` for recent decisions, then run `!git log --oneline -10` and `!git status` to understand the current state. Look for any TODO/FIXME comments in modified files.

Produce a structured status report:

## Status Report

**Done (this session):** [list recent commits or completed work]

**In Progress:** [list anything partially done or staged]

**Blocked / Needs Decision:** [list anything waiting on input or a choice]

**Next Steps:** [list the most logical next actions]

Keep each item to one line. Be direct.
