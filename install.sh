#!/usr/bin/env bash
# Restore the Pixel Nocturne theme, its wallpapers and its two shell plugins
# (the audio spectrum in the bar and the wallpaper aura).
set -euo pipefail

here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
theme_src="$here/theme"
theme_dst="$HOME/.config/omarchy/themes/pixel-nocturne"
plugin_dst="$HOME/.config/omarchy/plugins"

[[ -f $theme_src/colors.toml ]] || {
  echo "install.sh: $theme_src/colors.toml not found" >&2
  exit 1
}

command -v omarchy >/dev/null || {
  echo "install.sh: omarchy not found" >&2
  exit 1
}

mkdir -p "$(dirname "$theme_dst")" "$plugin_dst"

echo "Installing the theme to $theme_dst"
rm -rf "$theme_dst"
cp -a "$theme_src" "$theme_dst"

for src in "$here"/plugins/*/; do
  [[ -d $src ]] || continue
  name=$(basename "$src")
  echo "Installing plugin $name"
  rm -rf "$plugin_dst/$name"
  cp -a "$src" "$plugin_dst/$name"
done

echo "Applying the theme"
omarchy theme set "Pixel Nocturne"

echo "Enabling the wallpaper aura"
omarchy plugin enable alexey.aura 2>/dev/null || true

echo "Putting the spectrum on the bar"
omarchy bar put alexey.spectrum --after omarchy.media 2>/dev/null || true

echo "Restarting the shell"
omarchy restart shell 2>/dev/null || true

cat <<'EOF'

Pixel Nocturne restored.

The theme is static: the live loops were removed and are not part of this
suite. Wallpapers and AI intros are in the theme's backgrounds/.

Turn the aura off with:  omarchy plugin disable alexey.aura
Take the spectrum off with:  omarchy plugin disable alexey.spectrum
EOF
