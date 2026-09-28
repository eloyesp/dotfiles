# AGENTS

This repo is the chezmoi source state for my machine
(`~/.local/share/chezmoi`). The files here are the source of truth for the
managed slice of `~`; the applied copies live in `~/.config` and
`~/.local/bin`. See `README.md` for the layout and commands.

Rules:

- Never leave an edit in `~/.config` uncommitted. Edit, `chezmoi re-add
  <path>`, then commit here. `chezmoi diff` must be empty when you finish.
- To start managing a file use `chezmoi add <path>`, never `cp` it into
  `dot_config/` by hand: the name carries the attributes (`dot_`, `symlink_`,
  `executable_`) and `.chezmoiignore` keeps this repo's own docs out of the
  target state.
- Commit conventions, as documented in
  `dot_config/agents/skills/git/SKILL.md`:
  - one commit per change, short imperative subject;
  - a file that already had local edits is committed as a baseline first,
    then the modifications;
  - automatic changes (omarchy updates) go in separate commits from manual
    ones;
  - supporting changes belong with the commit they support, not in a
    follow-up.
- Check `git status` here and run `chezmoi verify` before calling a task
  done.

Tips:

- When users ask about tool features or behavior, check the man pages and
  README files first (e.g. `man foot`, `pacman -Ql <package> | grep
  README`) before suggesting alternatives or workarounds.
- `dot_config/AGENTS.md` and `dot_config/README.md` describe the older
  "`~/.config` is a git repo" workflow. They are kept as they were, because
  they are themselves managed files; the rules above supersede them.
