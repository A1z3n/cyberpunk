#!/usr/bin/env bash
# Remove the Pixel Nocturne suite's theme and plugins. The current wallpaper
# and theme selection are left as they are; pick another theme afterwards.
set -euo pipefail

theme="$HOME/.config/omarchy/themes/pixel-nocturne"
plugins="$HOME/.config/omarchy/plugins"

read -r -p "Remove the Pixel Nocturne theme and the aura/spectrum plugins? [y/N] " answer
case ${answer:-} in
  y|Y) ;;
  *) echo "Nothing removed."; exit 0 ;;
esac

omarchy plugin disable alexey.aura 2>/dev/null || true
omarchy plugin disable alexey.spectrum 2>/dev/null || true

rm -rf "$theme" "$plugins/alexey.aura" "$plugins/alexey.spectrum"

echo "Removed. Choose another theme with: omarchy theme switcher"
