#!/bin/bash

cd "$(dirname "$0")" || exit 1

case "$(uname -s)" in
  Darwin) os=macos ;;
  Linux) os=linux ;;
  *) echo "Unsupported OS: $(uname -s)" >&2; exit 1 ;;
esac

stow --target="$HOME" -v mpv
stow --target="$HOME" -v vim
stow --target="$HOME" -v nvim
stow --target="$HOME" -v tmux
stow --target="$HOME" -v zathura
stow --target="$HOME" -v zsh
stow --target="$HOME" -v ghostty

# OS-specific packages (e.g. vscode-macos, ghostty-macos). No folding, so that
# app directories like ~/.config/Code aren't symlinked into this repo whole.
for pkg in *-"$os"/; do
  [ -d "$pkg" ] && stow --target="$HOME" --no-folding -v "${pkg%/}"
done
