. "$HOME/.local/bin/env"

# Added by Antigravity
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"

# Load completion system
autoload -Uz compinit
compinit

# Starship prompt
eval "$(starship init zsh)"

# >>> terminal-upgrades >>>

# Starship prompt
command -v starship >/dev/null && eval "$(starship init zsh)"

# Better command history
command -v atuin >/dev/null && eval "$(atuin init zsh)"

# Fuzzy finder
command -v fzf >/dev/null && eval "$(fzf --zsh)"

# Smarter cd
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"

# Auto-load per-project env vars
command -v direnv >/dev/null && eval "$(direnv hook zsh)"

# Better ls/cat
alias ls='eza --icons --group-directories-first'
alias ll='eza -lah --icons --group-directories-first --git'
alias la='eza -lah --icons --group-directories-first'
alias cat='bat'
alias top='btop'
alias du='dust'

# Better git diff
command -v delta >/dev/null && git config --global core.pager delta
command -v delta >/dev/null && git config --global interactive.diffFilter "delta --color-only"
command -v delta >/dev/null && git config --global delta.navigate true
git config --global merge.conflictstyle zdiff3

# Zsh plugins: keep near the end
if [ -f "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]; then
  source "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
fi

if [ -f "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]; then
  source "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi

# <<< terminal-upgrades <<<

# >>> fix-ls-eza >>>
# Keep normal macOS ls behavior for commands like: ls -lt, ls -ltr
unalias ls 2>/dev/null

# Use eza for pretty listing
alias l='eza --icons --group-directories-first'
alias ll='eza -lah --icons --group-directories-first --git'
alias la='eza -lah --icons --group-directories-first'

# eza time-sorted shortcuts
alias lt='eza -lah --icons --group-directories-first --git --sort newest'
alias ltr='eza -lah --icons --group-directories-first --git --sort oldest'
# <<< fix-ls-eza <<<
