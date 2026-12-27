#!/usr/bin/env bash
set -euo pipefail

sink='@DEFAULT_AUDIO_SINK@'

case "${1:-}" in
    --mute)
        wpctl set-mute "$sink" toggle
        exit 0
        ;;
    --increase)
        wpctl set-volume "$sink" 5%+ -l 1.0
        exit 0
        ;;
    --decrease)
        wpctl set-volume "$sink" 5%-
        exit 0
        ;;
    --menu)
        current=$(wpctl get-volume "$sink" | awk '{ printf "%.0f", $2 * 100 }')
        choice=$(seq 0 5 100 | sed 's/$/%/' | rofi -dmenu -i -p "Volume (${current}%): ")
        [[ "$choice" =~ ^([0-9]+)%$ ]] || exit 0
        wpctl set-volume "$sink" "${BASH_REMATCH[1]}%"
        ;;
esac
