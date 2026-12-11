#!/bin/bash
# Links the files that must live outside ~/.config to their copies in this repo.
# Run it on each Mac after you clone the repo to ~/.config. It moves a file that
# is already there to <file>.backup-<time> first, and skips links that are correct.
set -euo pipefail

repo="$HOME/.config"
stamp=$(date +%Y%m%d-%H%M%S)

link() {
  local target="$repo/$1" dest="$2"
  if [[ -L $dest && $dest -ef $target ]]; then
    echo "ok      $dest"
    return
  fi
  mkdir -p "$(dirname "$dest")"
  if [[ -e $dest || -L $dest ]]; then
    mv "$dest" "$dest.backup-$stamp"
    echo "backup  $dest.backup-$stamp"
  fi
  ln -s "$target" "$dest"
  echo "linked  $dest -> $target"
}

link zsh/zshrc "$HOME/.zshrc"
link zsh/zprofile "$HOME/.zprofile"
link codex/config.toml "$HOME/.codex/config.toml"
