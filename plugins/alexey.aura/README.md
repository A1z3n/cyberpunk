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
  picture by `1 + glow * (glowDark + glowBright * luminance)`: highlights
  bloom, dark pixels stay put. `glow = (glowBase + glowLevel * level +
  glowFlash * flash) * glowGain`, and all coefficients are QML properties
  passed as uniforms; `glowGain` is picked per wallpaper.
- `bin/pulse.py` captures the default sink monitor with `parec`, runs
  overlapping 2048-point FFTs through FFTW and prints
  `level bass beat punch b0 … b15` at about 47 fps. `beat`/`punch` are a kick
  (bass onset against a rolling average) and its strength.

## Tuning

Everything below lives in `Service.qml` and needs only a shell restart:

| Property | Default | What it does |
|---|---|---|
| `glowBase` | `0.015` | glow in silence |
| `glowLevel` | `0.09` | glow added by the smoothed loudness |
| `glowFlash` | `0.16` | glow added by a kick |
| `glowDark` | `0.35` | share of the glow a black pixel gets |
| `glowBright` | `0.65` | the extra a white pixel gets (keep `dark + bright = 1`) |
| `glowGains` | all `1.0` | per-wallpaper multiplier for the whole glow |
| `zoomLevel` | `0.004` | zoom added by the loudness |
| `zoomFlash` | `0.15` | zoom added by a kick |

Per-wallpaper glow: `glowGains` is keyed by the file's stem (name without the
extension), and anything not listed uses `1.0`. It scales the whole glow, so a
bright picture can be tamed and a dim one pushed without touching the
coefficients above:

```qml
property var glowGains: ({
  "1-moon-rise": 1.0,
  "2-city-lights": 1.4,
  "3-rain-street": 1.0,
  "4-night-city": 0.7,
  "5-cyberpunk": 1.0
})
```

The kick's shape:

- `Behavior on flash` duration (150 ms) — how fast a kick fades.
- `flashTimer` interval (120 ms) — how long it holds before fading.
- `Math.max(0.25, p / 100)` in the pulse reader — the weakest visible kick.

`bin/pulse.py`:

- `BEAT_REFRACTORY` and the `flux > max(0.09, flux_avg * 2.4)` test — what
  counts as a kick; the fourth output column is its punch.
- `LEVEL_ATTACK` / `LEVEL_RELEASE` — smoothing of the overall level.
- `FLOOR_DB` / `CEIL_DB` — the loudness range mapped to 0..1.

Apply changes with `omarchy restart shell`. The shader only needs a rebuild if
its code (not these coefficients) changes:

```bash
/usr/lib/qt6/bin/qsb -o shaders/wall.frag.qsb --qt6 shaders/wall.frag
```

Preview without music: set `forceDemo: true` in `Service.qml` and run
`omarchy restart shell`.

## Off / on

```bash
omarchy plugin disable alexey.aura
omarchy plugin enable alexey.aura
```
