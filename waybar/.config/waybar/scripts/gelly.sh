#!/usr/bin/env bash

if ! pgrep -x gelly > /dev/null; then
    echo '{"text":"","tooltip":"Nothing playing","class":"stopped"}'
    exit 0
fi

info="$(gelly --info 2>/dev/null)"

if [[ -z "$info" ]]; then
    echo '{"text":"","tooltip":"Nothing playing","class":"stopped"}'
    exit 0
fi

printf '%s' "$info" | jq -c '{
    text:   "\(.artists | join(", ")) — \(.title)",
    tooltip: "\(.artists | join(", ")) — \(.album)",
    class:  "playing"
}'
