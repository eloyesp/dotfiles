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
