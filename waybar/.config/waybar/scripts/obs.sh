#!/usr/bin/env bash

notify() {
    notify-send -i obs "OBS" "$1"
}

if pgrep -x obs >/dev/null; then

    case "$1" in
        toggle-record)
            if [[ $(obs-cmd recording status) == *"Active: false"* ]]; then
                obs-cmd recording start
                notify "Started a new recording."
            else
                obs-cmd recording stop
                notify "Stopped recording."
            fi
            ;;
        toggle-scene)
            if [[ $(obs-cmd scene current) == *"Desktop" ]]; then
                obs-cmd scene switch Camera
                notify "Switched to scene 'Camera'"
            else
                obs-cmd scene switch Desktop
                notify "Switched to scene 'Desktop'"
            fi
            ;;
        *)
            scene=$(obs-cmd scene current | sed -n 's/^Current scene: //p')

            if [[ $(obs-cmd recording status) == *"Active: false"* ]]; then
                printf '{"text":"OBS Stopped - %s","class":"connected","tooltip":"OBS: Not currently recording."}' $scene
            elif [[ $(obs-cmd recording status) == *"Active: true"* ]]; then
                printf '{"text":"OBS Recording - %s","class":"connected","tooltip":"OBS: Recording in progress."}' $scene
            fi
            ;;
    esac

fi
