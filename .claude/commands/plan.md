---
description: Create a structured implementation plan before coding — read-only exploration
argument-hint: <feature or task description>
allowed-tools: Read, Glob, Grep, Bash
---

The user wants to implement: $ARGUMENTS

**Do NOT write any code or files yet.** Your job is to plan only.

## Steps

1. Read `MEMORY.md` for relevant prior decisions
2. Read `context/architecture.md` for system context
3. Explore the relevant parts of the codebase (Glob, Grep, Read)
4. Identify all files that will need to be created or changed

## Output Format

Produce a plan with these sections:

### Approach
[One paragraph describing the implementation strategy]

### Files to Change
| File | Change |
|---|---|
| `path/to/file` | What needs to happen |

### Implementation Sequence
1. [First step]
2. [Second step]
...

### Risks & Open Questions
- [Anything the user must decide before you proceed]
- [Anything that could go wrong]

### Recommendation
[What to do first and why]

---
End with: **Ready to implement? Say yes to proceed.**
