#!/usr/bin/env bash
# lets reaper (native) open audio files in melodyne (wine).
# reaper calls it like this:
# melodyne-editor.sh "/home/simon/.../take.wav"

set -euo pipefail

MELODYNE_EXE="${HOME}/.wine/drive_c/Program Files/Celemony/Melodyne 5/Melodyne.exe"

# posix path -> windows path (Z:\ maps to /)
WIN_PATH="$(winepath -w -- "$1")"

exec wine "$MELODYNE_EXE" "$WIN_PATH"
