#!/bin/sh
# Downloads MediaPipe.tox (torinmb/mediapipe-touchdesigner v0.6.1), which is too large for GitHub.
# untitled-project-1.toe loads it as an external tox from mediapipe/MediaPipe.tox.
set -e
cd "$(dirname "$0")"
VERSION=v0.6.1
TMP=$(mktemp -d)
curl -L -o "$TMP/release.zip" "https://github.com/torinmb/mediapipe-touchdesigner/releases/download/$VERSION/release.zip"
unzip -q -o "$TMP/release.zip" "toxes/MediaPipe.tox" -d "$TMP"
mkdir -p mediapipe
mv "$TMP/toxes/MediaPipe.tox" mediapipe/MediaPipe.tox
rm -rf "$TMP"
echo "Installed mediapipe/MediaPipe.tox"
