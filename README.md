# My dotfiles

I'm using [chezmoi](https://chezmoi.io) to my dotfiles. Only the hand-written,
portable slice is managed, the rest is simply the system default.

## Skills

There are two folders for skills, so custom skills are written to the
`dot_agents` and linked on `dot_claude`.

## Workflow

Start managing a file:

```sh
chezmoi add ~/.config/foo/bar   # creates dot_config/foo/bar in this repo
chezmoi cd                      # cd to the state directory
chezmoi edit                    # edit a file, use with --update or --watch
chezmoi re-add file             # copy the edit into the source state
chezmoi diff                    # must be empty
chezmoi update                  # bring new changes
```

## Conventions

- only files edited by hand are managed
- a baseline (unmodified) commit is added first for each existing file
- automatic changes (updates) get their own commit

## Gotchas

- changing `idle.screensaver` or `idle.lock` in `dot_config/omarchy/shell.json`,
  by hand or from the Omarchy settings panel, silently kills idle detection
  until `omarchy restart shell`: the shell hot-reloads the file and rewrites
  `IdleMonitor.timeout` on a live monitor, and quickshell leaves that monitor
  deaf (quickshell-mirror/quickshell#938, fixed in the unreleased PR #1097)
- the machine never suspends on idle: logind runs with `IdleAction=ignore`, so
  suspend only comes from the lid switch, `SUPER+SHIFT+XF86PowerOff` or the menu
