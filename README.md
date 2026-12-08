# TENSION — Interactive Gesture Experiment

Real-time TouchDesigner piece: the polygon between both hands' thumbs and index fingers
(webcam + MediaPipe) becomes a distortion field — Bayer dithering, directional pixel displacement,
velocity scanlines and inversion, contained inside crisp hairline geometry. Strictly black and white.

## Setup

1. `sh TENSION/setup_mediapipe.sh` — downloads `MediaPipe.tox` (178 MB, not stored in git).
2. Open `TENSION/TENSION.toe` in TouchDesigner 2025.
3. Allow camera access when asked.

## Use

- All controls live on `/project1/controls`: canvas source (typography / image / webcam), simulated
  tracking, mirror, intensity, dither scale, displacement, scanlines, smoothing, line thickness,
  anchor size, sensitivity, release time, open/close fullscreen output.
- Browser preview: http://127.0.0.1:9980 (served from TouchDesigner, localhost only).
  Keys: `1` `2` `3` source · `S` simulate · `A` annotations · `F` fullscreen.

## Network sections

00 Canvas · 01 Hand tracking · 02 Gesture processing · 03 Dynamic geometry & masking ·
04 Visual effects (`glsl_tension`) · 05 Final composition.

Runs at 1280×720 (TouchDesigner Non-Commercial resolution cap).
Fonts: IBM Plex Sans / Mono (SIL Open Font License).
MediaPipe integration: [torinmb/mediapipe-touchdesigner](https://github.com/torinmb/mediapipe-touchdesigner).
