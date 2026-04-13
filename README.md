# dotfiles

My personal dotfiles.

## What's included

| File/Dir | Description |
|---|---|
| `.zshrc` | Zsh config — aliases, history, autocomplete, plugins |
| `.gitconfig` | Git config — aliases, delta pager, rebase defaults |
| `.gitignore_global` | Global gitignore |
| `.config/zed/` | Zed editor settings and keymap |
| `.config/mise/` | [mise](https://mise.jdx.dev/) tool version config |
| `.config/gh/` | GitHub CLI config |

## Installation

### Prerequisites

Install required tools via Homebrew:

```bash
# Symlink manager
brew install stow

# Shell tools
brew install starship mise fzf eza bat ripgrep lazygit git-delta

# Zsh plugins
brew install zsh-autosuggestions zsh-syntax-highlighting zsh-history-substring-search zsh-completions
```

### Apply

```bash
git clone https://github.com/rculbertson/dotfiles ~/git/dotfiles
cd ~/git/dotfiles
stow .
```

Stow will symlink everything into `$HOME`, mirroring the repo's directory structure.

## Machine-specific config

Two files are sourced by `.zshrc` but not included in this repo:

- `~/.zshrc.local` — machine-specific PATH entries, tool init scripts, etc.
- `~/.secrets` — API keys and other credentials

## Adding new dotfiles

Move the file into the repo (mirroring its path relative to `$HOME`), then re-run Stow:

```bash
mv ~/.some-config ~/git/dotfiles/.some-config
cd ~/git/dotfiles
stow .
```

Stow will create the symlink at the original location. New files under `.config/` work the same way — just preserve the directory structure.
