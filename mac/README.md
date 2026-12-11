# mac: my macOS dotfiles (December 2026)

The configs from my Mac, saved before I returned the laptop. The other folders in this repo are older and are not mine.

## Restore on a new Mac

1. Install Homebrew, then uv (`curl -LsSf https://astral.sh/uv/install.sh | sh`). `.zshrc` and `.profile` read `~/.local/bin/env`, which the uv installer writes.
2. `sh install.sh`: copies every file below into place. A different file already at a target is kept as `<file>.bak`.
3. `brew bundle --file=Brewfile`: brew formulae, casks, VS Code extensions and global npm packages.
4. Set the git e-mail: `.gitconfig` here has the GitHub no-reply address instead of my real one.

## What is here

| Folder | Goes to | What |
|---|---|---|
| `home/` | `~/` | zsh (starship, atuin, fzf, zoxide, direnv, eza, bat, delta), bash, git, tmux |
| `config/` | `~/.config/` | starship, atuin, Ghostty (Tokyo Night), global gitignore, gh, fish, rex |
| `claude/` | `~/.claude/` | Claude Code settings, the `/codeflow` command |
| `vscode/` | `~/Library/Application Support/Code/User/` | VS Code settings and keybindings |
| `Brewfile` | | everything installed with brew, VS Code and npm |

Claude Code plugins come back with `/plugin` after `settings.json` is in place: `superpowers` and `clangd-lsp` (marketplace `anthropics/claude-plugins-official`) and `last30days` (marketplace `mvanhorn/last30days-skill`). Skills installed with `npx skills add`: `vercel-labs/skills` (find-skills), `mvanhorn/last30days-skill`, `AminBlg/SimpleEnglish` (simple-english).

## Left out on purpose

SSH keys and hosts, kubeconfig, Docker auth, API keys and tokens (Codex, Hermes, last30days, gh), shell history, caches, and everything about my former employer's work.
