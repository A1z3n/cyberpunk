# Cyberpunk

An Omarchy theme with pixel-art night wallpapers and AI intros, plus two shell
plugins that put the music into the desktop:

- `theme/` — the Omarchy theme: `colors.toml`, two cyberpunk night wallpapers
  and their AI intros (`backgrounds/intros/`). No live loops: the wallpapers
  are static.
- `plugins/alexey.aura/` — the wallpaper aura: the bright pixels lift with the
  music and bloom on a kick, the picture flinches slightly. It needs `python3`
  and `parec` (both ship with Omarchy) and uses FFTW.
- `plugins/alexey.spectrum/` — the five-bar audio spectrum next to the media
  title in the bar. It needs `python3` and `parec`.

## Install

```bash
git clone https://github.com/A1z3n/pixel-nocturne
cd pixel-nocturne
./install.sh
```

The script copies the theme and plugins into `~/.config/omarchy/`, runs
`omarchy theme set "Cyberpunk"`, enables the aura, puts the spectrum after
`omarchy.media`, and restarts the shell.

## After installing

- The wallpaper selectable today is the still in `theme/backgrounds/`; intros
  play on background changes.
- Aura on/off: `omarchy plugin disable alexey.aura` / `enable`.
- Spectrum on/off: `omarchy plugin disable alexey.spectrum` / `enable`.
- Tuning: `plugins/alexey.aura/Service.qml` (zoom, kick decay) and
  `shaders/wall.frag` (glow). Rebuild the shader after editing it:
  `/usr/lib/qt6/bin/qsb -o shaders/wall.frag.qsb --qt6 shaders/wall.frag`.
- If the wallpaper ever starts moving, a leftover `backgrounds/loops/` made
  OWE play a theme loop; this repository ships none.

## Remove

```bash
./uninstall.sh
```
