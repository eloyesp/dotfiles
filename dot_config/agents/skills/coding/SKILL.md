---
name: coding
description: >
  REQUIRED for coding related tasks. Use when editing ~/projects/ or files with
  extensions .rb, .sh or executable scripts.
  Triggers: Commit, code, script, automate.
---

# Coding Skill

This skill is to write, edit and review code that the current user is working on, not code owned by the system or vendored. It specify user preferences and conventions he follows.
Triggers: writing/editing/reviewing source code, committing changes.

## Code Rules

- Readability first — code should be fun to read by a human
- Extract functions to make self-documented code.
- Minimal & simple — second priority is brevity.
- Keep lines under 80 chars when possible.
- Count lines before/after changes; warn if >20 net lines added or any new
  dependency is introduced
- Language preference: Ruby > Bash > alternatives
- Ruby: use OOP style, prevent the use of global scope; ask before creating
  classes. Use ruby conventions: name methods by return value, not process.

## Commit Rules

- One commit per logical change
- Short title, no type/scope prefix
- Body only for design decisions
- Noisy changes get their own commit
- Review diff before committing — remove unused vars, dead code, default config, unnecessary lines
