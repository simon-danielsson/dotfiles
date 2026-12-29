#!/usr/bin/env bash

# workspace-scale.sh
#
# Scales the output you are on to 1:1 when the gaming workspace is focused,
# and restores the desktop scale when you leave it.
#
# Dependencies: bash, jq, swaymsg (sway / swayfx)
# Autostart from ~/.config/sway/config:   exec ~/.config/sway/workspace-scale.sh

# guard so that only one instance is active at a time
exec 9>"${XDG_RUNTIME_DIR:-/tmp}/workspace-scale.lock"
flock -n 9 || exit 0

GAME_WS="9"          # exact workspace name of the gaming workspace
NORMAL_SCALE="1.5"   # scale for every other workspace
GAME_SCALE="1"       # scale while the gaming workspace is focused

command -v jq >/dev/null 2>&1 || { echo "workspace-scale: jq is required" >&2; exit 1; }
command -v swaymsg >/dev/null 2>&1 || { echo "workspace-scale: swaymsg not found" >&2; exit 1; }

# Output currently set to GAME_SCALE, so we know what to restore.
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

# Apply for whatever workspace is focused right now, so starting the script
# while already sitting on the gaming workspace behaves correctly.
focused="$(swaymsg -t get_workspaces | jq -r '.[] | select(.focused) | "\(.name)\t\(.output)"')"
apply "$(cut -f1 <<<"$focused")" "$(cut -f2 <<<"$focused")"

# React to workspace events until sway restarts or the script is killed.
swaymsg -t subscribe -m '["workspace"]' | while IFS= read -r event; do
change="$(jq -r '.change' <<<"$event")"

case "$change" in
    focus|init) ;;
    *) continue ;;
esac

    # focus events nest the workspace under "current"; init events are flat.
    name="$(jq -r '.current.name // .name // empty' <<<"$event")"
    out="$(jq -r '.current.output // .output // empty' <<<"$event")"

    apply "$name" "$out"
done
