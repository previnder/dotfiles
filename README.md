# dotfiles

My personal configuration files for macOS and Linux, managed with [GNU Stow](https://www.gnu.org/software/stow/).

Run `./stow.sh` to install.

## Layout

- `<name>/` is a Stow package installed on every OS.
- `<name>-macos/` and `<name>-linux/` are installed only on that OS. Use them
  when a config lives at a different path, or needs OS-specific settings.
- `vscode/` holds the VS Code config files themselves (not a Stow package).
  `vscode-macos/` and `vscode-linux/` symlink to them from each OS's path.

Small differences inside a file are handled with the tool's own conditionals:
`type brew` in `.zshrc`, `if-shell` in `.tmux.conf`, and
`config-file = ?os.conf` in Ghostty (the `os.conf` comes from `ghostty-<os>/`).
