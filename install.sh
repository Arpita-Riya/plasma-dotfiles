#!/usr/bin/env bash
# Copies configs into ~/.config and shell files into ~. Existing files are backed up first.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
bak="$HOME/.config/dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$bak" "$HOME/.local/share/wallpapers"
cp "$here"/wallpaper/* "$HOME/.local/share/wallpapers/"
for f in "$here"/config/*; do
  name="$(basename "$f")"
  [ -e "$HOME/.config/$name" ] && cp "$HOME/.config/$name" "$bak/"
  sed "s|@HOME@|$HOME|g" "$f" > "$HOME/.config/$name"
done
for f in "$here"/shell/.[!.]*; do
  name="$(basename "$f")"
  [ -e "$HOME/$name" ] && cp "$HOME/$name" "$bak/"
  cp "$f" "$HOME/$name"
done
mkdir -p "$HOME/.config/kitty"
[ -d "$HOME/.config/kitty" ] && cp -r "$HOME/.config/kitty" "$bak/kitty" 2>/dev/null || true
cp -r "$here"/kitty/. "$HOME/.config/kitty/"
mkdir -p "$HOME/.config/yazi"
[ -d "$HOME/.config/yazi" ] && cp -r "$HOME/.config/yazi" "$bak/yazi" 2>/dev/null || true
cp "$here"/yazi/* "$HOME/.config/yazi/"
mkdir -p "$HOME/.local/share/plasma/look-and-feel"
cp -r "$here"/look-and-feel/. "$HOME/.local/share/plasma/look-and-feel/"
echo "Backup in $bak. Log out and back in to apply."
