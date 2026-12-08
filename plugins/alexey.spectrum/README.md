# Audio Spectrum

Five live audio bars next to the media title in the Omarchy bar.

The widget listens to what is playing (through MPRIS, the same players the media
widget shows), starts a small capture helper only while playback is running,
and stops it when paused, so an idle bar costs nothing.

## How it works

- `BarWidget.qml` — draws five rounded bars and starts `bin/spectrum.py` only
  while an MPRIS player reports `isPlaying`.
- `bin/spectrum.py` — captures the default sink's monitor with `parec`, runs a
  2048-point FFT through FFTW (`libfftw3f`), folds it into five log-spaced bands
  (40 Hz – 9 kHz), and prints smoothed 0–100 levels at about 23 fps.

No cava, no extra packages: `python3`, `parec` (PipeWire/PulseAudio) and
`fftw` are already on Omarchy.

## Placement

```bash
omarchy bar put alexey.spectrum --after omarchy.media
```

## Preview without audio

```bash
omarchy agent look plugin ~/.config/omarchy/plugins/alexey.spectrum --set 'demo=20 60 40 90 55'
```

## Tuning

In `bin/spectrum.py`: `BANDS` sets the frequency edges, `FLOOR_DB`/`CEIL_DB`
the range mapped to empty/full bars, `RELEASE` how quickly bars fall.
