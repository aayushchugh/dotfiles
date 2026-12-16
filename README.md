# dotfiles

My terminal setup for macOS: Ghostty, tmux, Neovim and Claude Code, in Catppuccin Mocha on charcoal.

## Install

```sh
git clone https://github.com/aayushchugh/dotfiles ~/dotfiles
~/dotfiles/install.sh
```

Needs [Homebrew](https://brew.sh). It installs the packages in `Brewfile` and links the configs into place.
Existing files are moved to `~/.dotfiles-backup`, not deleted. Use `install.sh --links` to only link.

## What's inside

| Tool | Config |
|---|---|
| Ghostty | `.config/ghostty` |
| Neovim (LazyVim) | `.config/nvim` |
| tmux and project switcher | `.config/tmux` |
| zsh, Starship, atuin | `.config/.zshrc`, `.config/starship.toml`, `.config/atuin` |
| git (delta), mise, pgcli | `.config/git`, `.config/mise`, `.config/pgcli` |
| lazygit, lazydocker, yazi, btop, gh-dash | `.config/<name>` |
| Claude Code status line and notifications | `claude` |

## Keys worth knowing

The tmux prefix is `Ctrl-s`.

| Key | Action |
|---|---|
| `Ctrl-f` in the shell, prefix `f` in tmux | Pick a project: opens nvim, Claude Code and a shell |
| prefix `W` | Claude Code on a new task in its own git worktree |
| prefix `\|` / `-` | Split side by side / stacked |
| `Ctrl-h/j/k/l` | Move between tmux panes and nvim splits |
| `Ctrl-r` / `Ctrl-t` | Search history / files |
| `` Ctrl-` `` | Drop-down terminal |
| `<leader>ac` in nvim | Toggle Claude Code |
| `<leader>db` / `<leader>tr` in nvim | Breakpoint / run the nearest test |

## Other tools

| Command | What it is |
|---|---|
| `lg` | lazygit |
| `lzd` | lazydocker |
| `yz` | yazi file manager; you stay in the folder you end up in |
| `btop` | system monitor |
| `gh dash` | your pull requests and issues |
| `pgcli <db>` | Postgres with autocomplete |
| `z <name>` | jump to a folder |

## Private settings

Work aliases and anything secret go in `~/.zshrc.local`. Name, email and signing key go in `~/.gitconfig`.
Neither is in this repo.
