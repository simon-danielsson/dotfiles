#!/usr/bin/env bash
#
# gsr.sh — gpu-screen-recorder controller for waybar (record + pause buttons)
#
# Usage:
#   gsr.sh status-record   -> print waybar JSON for the record button
#   gsr.sh status-pause    -> print waybar JSON for the pause button
#   gsr.sh toggle-record  -> start/stop recording
#   gsr.sh toggle-pause   -> pause/resume recording
#
# NOTE: GSR's IPC has no "query pause state" command, so pause state is
# tracked in a file under $XDG_RUNTIME_DIR. Our script is the only thing
# that pauses/resumes, so it is the authority on that state.
#
# AUDIO: each entry in AUDIO_SOURCES becomes its own audio track in the
# .mkv. NEVER join them with '|' — that merges them into ONE track.
# Allowed values (see man page): default_output, default_input,
# device:<name>, app:<name>, app-inverse:<name>.
# NOTE: the script swallows GSR's own output. If recording doesn't start,
# run your command by hand WITHOUT the redirections to see the error.

set -u

####################### hardcoded settings #######################
readonly GSR_SOCKET="$XDG_RUNTIME_DIR/gsr.sock"
readonly SAVE_DIR="$HOME/Videos/recordings"
readonly FILE_PREFIX="rec"
readonly CONTAINER="mkv"          # mkv keeps tracks separate; ext picks container
readonly CAPTURE="screen"         # -w: "screen", monitor name, "portal", ...
readonly FPS="60"                # -f
readonly QUALITY="very_high"      # -q
readonly CODEC=""                 # -k: "" = auto (h264)
readonly WAYBAR_SIGNAL=8          # waybar "signal:" -> SIGRTMIN+8
# Each element = one -a flag = one audio track in the file.
# ORDER MATTERS: first entry = audio track 1, second = track 2.
readonly -a AUDIO_SOURCES=(
    "default_output"
    "default_input"
)
###################################################################

readonly STATE_FILE="$XDG_RUNTIME_DIR/gsr-rec.state"    # "recording" | "paused"
readonly RECENT_FILE="$XDG_RUNTIME_DIR/gsr-rec.file"    # path of current/last recording

gsr_cli() { gsr-cli -ipc "$GSR_SOCKET" "$@"; }

# Tell waybar to re-run the status commands immediately instead of waiting
# for the next poll. Signal number must match the "signal" option in the
# waybar module config.
refresh_waybar() {
    sleep 0.3   # give GSR a moment to create/destroy the socket
    pkill -SIGRTMIN+"$WAYBAR_SIGNAL" waybar 2>/dev/null || true
}

set_state() { printf '%s' "$1" > "$STATE_FILE"; }
get_state() {
    if [[ -f "$STATE_FILE" ]]; then
        cat "$STATE_FILE"
    else
        echo "recording"
    fi
}

is_running() { gsr_cli status >/dev/null 2>&1; }   # exit 0 = running

start_recording() {
    mkdir -p "$SAVE_DIR"
    local file
    file="$SAVE_DIR/${FILE_PREFIX}_$(date +%Y-%m-%d_%H-%M-%S).$CONTAINER"
    printf '%s' "$file" > "$RECENT_FILE"
    rm -f "$STATE_FILE"

    # Build the -a args: one per source, hence one audio track per source.
    local -a audio_args=()
    local src
    for src in "${AUDIO_SOURCES[@]}"; do
        audio_args+=(-a "$src")
    done

    # shellcheck disable=SC2086  (empty vars expand to nothing on purpose)
    gpu-screen-recorder \
        -w "$CAPTURE" \
        -f "$FPS" \
        "${audio_args[@]}" \
        -q "$QUALITY" \
        ${CODEC:+-k "$CODEC"} \
        -o "$file" \
        -ipc "$GSR_SOCKET" \
        >/dev/null 2>&1 &
}

stop_recording() {
    gsr_cli stop >/dev/null 2>&1 || true   # reply contains the saved path
    rm -f "$STATE_FILE"
}

toggle_record() {
    if is_running; then
        stop_recording
        notify-send --app-name="gpu-screen-recorder" "gpu-screen-recorder" \
            "Stopped recording!\nSaved to:\n$(cat "$RECENT_FILE")"
    else
        start_recording
        notify-send --app-name="gpu-screen-recorder" "gpu-screen-recorder" \
            "Started recording screen to file:\n$(cat "$RECENT_FILE")\nAudio: ${#AUDIO_SOURCES[@]} tracks"
    fi
    refresh_waybar
}

toggle_pause() {
    is_running || return 0   # nothing to pause

    if [[ "$(get_state)" == "paused" ]]; then
        gsr_cli set-paused false >/dev/null 2>&1 && set_state "recording"
        notify-send --app-name="gpu-screen-recorder" "gpu-screen-recorder" "Recording again!"
    else
        gsr_cli set-paused true >/dev/null 2>&1 && set_state "paused"
        notify-send --app-name="gpu-screen-recorder" "gpu-screen-recorder" "Paused recording!"
    fi
    refresh_waybar
}

status_record() {
    if is_running; then
        printf '{"text": "⏹", "class": "gsr-active", "tooltip": "Stop recording"}'
    else
        printf '{"text": "⏺", "class": "gsr-idle", "tooltip": "Start recording"}'
    fi
}

status_pause() {
    if is_running; then
        if [[ "$(get_state)" == "paused" ]]; then
            printf '{"text": "▶", "class": "gsr-paused", "tooltip": "Resume"}'
        else
            printf '{"text": "⏸", "class": "gsr-active", "tooltip": "Pause"}'
        fi
    else
        printf '{"text": "⏸", "class": "gsr-idle", "tooltip": "Not recording"}'
    fi
}

case "${1:-}" in
    status-record)  status_record ;;
    status-pause)   status_pause ;;
    toggle-record)  toggle_record ;;
    toggle-pause)   toggle_pause ;;
    *)
        echo "usage: $0 status-record|status-pause|toggle-record|toggle-pause" >&2
        exit 1
        ;;
esac
