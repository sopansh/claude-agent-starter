# Project Conventions

> Fill this in as patterns emerge. Claude reads this when writing new code to stay consistent.

## Naming

| Thing | Convention | Example |
|---|---|---|
| Files | [kebab-case / snake_case] | `my-file.ts` |
| Variables | [camelCase / snake_case] | `myVariable` |
| Functions | [camelCase / snake_case] | `doThing()` |
| Classes | [PascalCase] | `MyClass` |
| Constants | [UPPER_SNAKE] | `MAX_RETRIES` |

## Code Patterns

### [Pattern Name]
**When to use:** [situation]  
**How:** [brief description or example]

```
// example code
```

## Anti-Patterns

Document things that were tried and rejected so they don't get re-introduced.

### [Anti-pattern name]
**Problem:** [what goes wrong]  
**Use instead:** [the correct approach]

## Git Conventions

- **Branch naming:** `feature/`, `fix/`, `chore/`, `docs/`
- **Commit style:** imperative mood, present tense (`Add retry logic`, not `Added retry logic`)
- **Commit scope:** one logical change per commit; use `/commit` command to stay honest

## File Organization

[Where do new files go? What lives at the root vs in subdirectories?]

## Testing Conventions

[How are tests named, where do they live, what needs to be tested vs what can be skipped?]
