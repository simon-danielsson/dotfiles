#!/usr/bin/env bash
# lets reaper (native) open audio files in melodyne (wine).
# reaper calls it like this:
# melodyne-editor.sh "/home/simon/.../take.wav"

set -euo pipefail

EXE="${HOME}/.wine/drive_c/Program Files/iZotope/RX 11 Audio Editor/win64/iZotope RX 11 Audio Editor.exe"

# posix path -> windows path (Z:\ maps to /)
WIN_PATH="$(winepath -w -- "$1")"

exec wine "$EXE" "$WIN_PATH"
