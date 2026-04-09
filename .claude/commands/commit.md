---
description: Stage relevant changes and create a well-formed git commit
allowed-tools: Bash
---

Current status:
!`git status`

Current diff:
!`git diff HEAD`

Recent commits (for style reference):
!`git log --oneline -5`

## Instructions

1. Review the diff above — identify what changed and why
2. Stage all relevant changes (do NOT include `.env`, `settings.local.json`, or unrelated files)
3. Write a commit message:
   - Subject line: imperative mood, present tense, under 72 chars (e.g. "Add retry logic to API client")
   - Body (optional): explain *why*, not *what*, if the change needs context
4. Create the commit

Do not amend existing commits. Always create a new commit.
