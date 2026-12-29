#!/usr/bin/env bash
# Scales the output you are on to 1:1 when the gaming workspace is focused,
# and restores the desktop scale when you leave it.
# Dependencies: bash, jq, swaymsg (sway / swayfx)
# ~/.config/sway/config: exec_always ~/.config/sway/workspace-scale.sh

exec 9>"${XDG_RUNTIME_DIR:-/tmp}/workspace-scale.lock"
flock -n 9 || exit 0

GAME_WS="9"
NORMAL_SCALE="1.5"
GAME_SCALE="1"

command -v jq >/dev/null 2>&1 || { echo "workspace-scale: jq is required" >&2; exit 1; }
command -v swaymsg >/dev/null 2>&1 || { echo "workspace-scale: swaymsg not found" >&2; exit 1; }

GAME_OUTPUT=""

apply() {
    local ws="$1" out="$2"

    [ -n "$out" ] || return
    [ -n "$ws" ] || return

    if [ "$ws" = "$GAME_WS" ]; then
        if [ "$GAME_OUTPUT" != "$out" ]; then
            swaymsg output "$out" scale "$GAME_SCALE" >/dev/null
            GAME_OUTPUT="$out"
        fi
    elif [ "$GAME_OUTPUT" = "$out" ]; then
        swaymsg output "$out" scale "$NORMAL_SCALE" >/dev/null
        GAME_OUTPUT=""
    fi
}

focused="$(swaymsg -t get_workspaces | jq -r '.[] | select(.focused) | "\(.name)\t\(.output)"')"
apply "$(cut -f1 <<<"$focused")" "$(cut -f2 <<<"$focused")"

swaymsg -t subscribe -m '["workspace"]' | while IFS= read -r event; do
change="$(jq -r '.change' <<<"$event")"

case "$change" in
    focus|init) ;;
    *) continue ;;
esac

name="$(jq -r '.current.name // .name // empty' <<<"$event")"
out="$(jq -r '.current.output // .output // empty' <<<"$event")"

apply "$name" "$out"
done
