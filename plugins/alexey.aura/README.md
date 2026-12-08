# Wallpaper Aura

The light in the wallpaper answers the music: the bright pixels lift with the
overall level and bloom on a kick, and the whole picture flinches a little.
There are no ribbons; the picture itself stays still otherwise.

## How it works

- `Service.qml` draws the current wallpaper itself in a fullscreen window on
  the shell's Bottom layer (above the OWE still, below every window, no input).
  It is only mapped while an MPRIS player reports `isPlaying`. After a
  background change it stays hidden for 3.6 s so the stock transition and the
  intro play first.
- `shaders/wall.frag` (compiled to `wall.frag.qsb`) multiplies the sampled
  picture by `1 + glow * (0.35 + 0.65 * luminance)`: highlights bloom, dark
  pixels stay put. `glow = 0.015 + 0.09 * level + 0.16 * flash`.
- `bin/pulse.py` captures the default sink monitor with `parec`, runs
  overlapping 2048-point FFTs through FFTW and prints
  `level bass beat punch b0 … b15` at about 47 fps. `beat`/`punch` are a kick
  (bass onset against a rolling average) and its strength.

Rebuild the shader after editing it:

```bash
/usr/lib/qt6/bin/qsb -o shaders/wall.frag.qsb --qt6 shaders/wall.frag
```

## Tuning

`shaders/wall.frag`:

- `glow` — `0.015 + 0.09 * level + 0.16 * flash`; raise the `flash` term for a
  stronger kick.

`Service.qml`:

- `zoom` — `1 + level * 0.004 + flash * 0.012`, the music's flinch.
- `Behavior` durations — how fast the kick falls (200 ms).
- `hold` timer — how long the layer stays hidden after a background change.

`bin/pulse.py`:

- `BEAT_REFRACTORY` and the `flux > max(0.09, flux_avg * 2.4)` test — what
  counts as a kick; the fourth output column is its punch.
- `LEVEL_*` — smoothing of the overall level.

Preview without music: set `forceDemo: true` in `Service.qml` and run
`omarchy restart shell`.

## Off / on

```bash
omarchy plugin disable alexey.aura
omarchy plugin enable alexey.aura
```
