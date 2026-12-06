#!/usr/bin/env bash

DIR="$HOME/Pictures/Screenshots/"

mkdir -p $DIR

DATE="$(date "+%F_%H%M%S")"
NAME="screenshot_${DATE}"

OUT="${DIR}${NAME}.png"

grim $OUT

notify-send -a "Screenshot" -i camera "New screenshot!" "$OUT"


