#!/bin/sh
# Copies these configs into place on a new Mac. A different file already at a target is kept as <file>.bak.
#   sh install.sh && brew bundle --file=Brewfile
set -eu
cd "$(dirname "$0")"

put() { # put <source> <target>
  mkdir -p "$(dirname "$2")"
  if [ -e "$2" ] && ! cmp -s "$1" "$2"; then cp "$2" "$2.bak"; fi
  cp "$1" "$2"
  echo "  $2"
}

for f in home/.[!.]*; do put "$f" "$HOME/$(basename "$f")"; done
(cd config && find . -type f) | while read -r f; do put "config/${f#./}" "$HOME/.config/${f#./}"; done
put claude/settings.json "$HOME/.claude/settings.json"
put claude/settings.local.json "$HOME/.claude/settings.local.json"
put claude/commands/codeflow.md "$HOME/.claude/commands/codeflow.md"
V="$HOME/Library/Application Support/Code/User"
put vscode/settings.json "$V/settings.json"
put vscode/keybindings.json "$V/keybindings.json"

echo "Done. Next: brew bundle --file=Brewfile"
