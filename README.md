# chezmoi source state

My personal `~/.config` for an Omarchy machine, kept as a
[chezmoi](https://chezmoi.io) source state in `~/.local/share/chezmoi`.
Only the hand-written, portable slice is managed; everything else in `~`
stays outside.

## Layout

| Source | Target |
| --- | --- |
| `dot_config/…` | `~/.config/…` |
| `dot_agents/skills/…`, `dot_claude/skills/…` | `~/.agents/skills/…`, `~/.claude/skills/…` |
| `dot_local/bin/executable_omarchy-safe-suspend` | `~/.local/bin/omarchy-safe-suspend` |
| `.chezmoiversion`, `.chezmoiignore` | chezmoi metadata |
| `README.md`, `AGENTS.md` | docs for this repo, listed in `.chezmoiignore` so chezmoi does not apply them as `~/README.md` |

Three names need a note:

- `dot_config/nvim/lua/plugins/symlink_theme.lua` →
  `~/.config/nvim/lua/plugins/theme.lua`, a symlink to the current omarchy
  theme. The `symlink_` attribute means "the file contents are the link
  target".
- `dot_{agents,claude}/skills/symlink_<skill>.tmpl` →
  `~/.{agents,claude}/skills/<skill>`, the symlinks that make opencode and
  claude find the skills. Same `symlink_` attribute plus a template, so the
  link target is `{{ .chezmoi.homeDir }}/.config/agents/skills/<skill>`
  instead of a hardcoded `/home/eloyesp`.
- `executable_omarchy-safe-suspend` → the `executable_` attribute is what
  makes the target mode 0755; the source file's own mode bit is ignored.

Files are applied as real copies, not symlinks, so an edit in `~/.config` is
not picked up until it is re-added.

## Workflow

Start managing a file:

```sh
chezmoi add ~/.config/foo/bar   # creates dot_config/foo/bar in this repo
git -C ~/.local/share/chezmoi commit
```

Change a file that is already managed:

```sh
$EDITOR ~/.config/foo/bar
chezmoi re-add ~/.config/foo/bar    # copy the edit into the source state
chezmoi diff                        # must be empty again
git -C ~/.local/share/chezmoi commit
```

On a fresh machine: `chezmoi init <repo>` then `chezmoi apply`.

Conventions, inherited from the old `~/.config` git repo:

- only files edited by hand are managed;
- a file that was already modified when it started being tracked is committed
  as a baseline first, then the modifications;
- automatic changes (omarchy updates) get their own commit, separate from
  manual ones;
- one commit per change, with a short imperative subject.

## History

The first 38 commits are a replay of the old `~/.config` git repository
(2026-09-12 → 2026-09-26): identical messages and author/committer
timestamps, new hashes, with paths renamed to chezmoi's convention. The two
commits after it add this file with `AGENTS.md`, and the `~/.agents` and
`~/.claude` skill symlinks.

## Not managed, by design

- omarchy's machine-specific files (`hypr/{monitors,input,looknfeel,autostart}.lua`),
  regenerated per machine;
- app state and caches (`Slack/`, `dconf/`, `BraveSoftware/`, `obsidian/`, …);
- `nvim/lazy-lock.json`, which changes on every plugin update;
- the pristine vendor half of the nvim config: everything that came from
  omarchy's `/etc/skel` nvim or the LazyVim starter and was never edited
  (`init.lua`, `lazy.lua`, `LICENSE`, the theme and scrolling plugins,
  `plugin/after/transparency.lua`, …). They are dropped with
  `chezmoi forget`, which leaves the files in place;
- omarchy's own skill symlinks (`~/.{agents,claude}/skills/{diagnose-crash,omarchy}`),
  which the package creates pointing at `/usr/share/omarchy`;
- `chezmoi-research.md` and other notes, which are not config.

## Gotchas

- `git config --global` writes to `~/.config/git/config`, which *is* managed:
  run `chezmoi re-add ~/.config/git/config` afterwards, or the change shows
  up in `chezmoi diff`.
- `~/.agents/skills/{coding,devops,git}` are symlinks into the managed
  `~/.config/agents/skills/`, so editing the skill edits the managed copy.
  Add a new skill to `~/.config/agents/skills/`, then
  `chezmoi add ~/.agents/skills/<skill>` and switch the new source entry to a
  `.tmpl` with `{{ .chezmoi.homeDir }}/.config/agents/skills/<skill>` so the
  link stays portable.
- Apps that rewrite a config through a temp file plus rename can leave
  chezmoi's copy behind; `chezmoi re-add` fixes it.
