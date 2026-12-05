#!/usr/bin/env bash

VPN="/usr/sbin/protonvpn"

get_status() {
    "$VPN" status 2>/dev/null | awk -F': ' '/^Status:/ {print $2}'
}

case "$1" in
    toggle)
        STATUS="$(get_status)"

        if [[ "$STATUS" == "Connected" ]]; then
            "$VPN" disconnect
        else
            "$VPN" connect
        fi
        ;;

    *)
        STATUS="$(get_status)"

        if [[ "$STATUS" == "Connected" ]]; then
            echo '{"text":"","class":"connected","tooltip":"Proton VPN: Connected"}'
        else
            echo '{"text":"","class":"disconnected","tooltip":"Proton VPN: Disconnected"}'
        fi
        ;;
esac
