# Untitled Touch Design Project 1

Real-time TouchDesigner piece: the polygon between both hands' thumbs and index fingers
(webcam + MediaPipe) becomes a grainy, Bayer-dithered multicolour heatmap over the full-colour camera
image, cycling over time and contained inside crisp hairline geometry. Every hand joint is tracked and
drawn as dots and bone lines. Twist or flip a hand so the shape folds over itself and the
folded lobe turns into a dark dithered negative.

## Setup

1. `sh untitled-project-1/setup_mediapipe.sh` — downloads `MediaPipe.tox` (178 MB, not stored in git).
2. Open `untitled-project-1/untitled-project-1.toe` in TouchDesigner 2025.
3. Allow camera access when asked.

## Use

- All controls live on `/project1/controls`: mirror, annotations, intensity, dither scale, smoothing,
  line thickness, anchor size, sensitivity, release time, open/close fullscreen output.
- Browser preview: http://127.0.0.1:9980 (served from TouchDesigner, localhost only).
- Web version: https://touch-design.vercel.app (`index.html`, MediaPipe hand tracking + WebGL in the browser).

## Network sections

00 Canvas (webcam) · 01 Hand tracking · 02 Gesture processing · 03 Dynamic geometry & masking ·
04 Visual effects (`glsl_tension`) · 05 Final composition.

Runs at 1280×720 (TouchDesigner Non-Commercial resolution cap).
Fonts: IBM Plex Sans / Mono (SIL Open Font License).
MediaPipe integration: [torinmb/mediapipe-touchdesigner](https://github.com/torinmb/mediapipe-touchdesigner).
