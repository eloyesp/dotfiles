---
name: git
description: >
  REQUIRED for any work on git repositories.
  Triggers: commit, amend, git.
---

# Git Skill

## Workflow

When working on a git repository, changes MUST be done one by one, doing one
commit per logical change — NEVER merge two semantic changes on the same
commit. Supporting changes (tests, docs, config for the artifact) belong with
their feature commit, not in a separate one. Noisy changes get their own
commit.

Always ask for confirmation before modifying existing commits or doing changes to
untracked files. Rebase actions always need user confirmation, even when a rebase
looks like the obvious way to finish a task. When the user asks for `fixup!`
commits, create exactly those and stop there — do not rebase, autosquash, or
otherwise fold them into earlier commits unless the user asks for that separately.

Within a git repository, the reason and context of changes belongs to the
commit message, NOT to code comments.

## Commit message conventions

- Subject line: imperative, capitalized, under 50 chars
- No type/scope prefix
- Never add a Co-Authored-By trailer to a commit you make
- Body explains the "why", wrapped to 72 chars, only when required
- Use !fix and !squash when it makes sense to correct old commits later
- Always end files with a trailing newline (git default, avoids noisy diffs)
- Review diff before committing — remove unused vars, dead code, default config, unnecessary lines
