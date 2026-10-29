---
name: commit
description: Write a one-line caveman-style commit message for the current changes and print it for copy and paste. Never runs git commit. Use when the user says "/commit" or asks for a commit message.
---

1. Read the staged diff (`git diff --cached`). If it is empty, read `git diff`.
2. Invoke the `caveman:caveman-commit` skill on that diff to write the message.
3. Return only the subject line in one code block. Add no other text.
4. Do not run `git commit`, `git add`, or any other git command that changes state.
