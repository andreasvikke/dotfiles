#!/usr/bin/env bash
set -euo pipefail

focused_output_json=$(hyprctl monitors -j | jq -ce 'map(select(.focused)) | first // empty')
output_name=$(jq -r '.name' <<<"$focused_output_json")
scale=$(jq -r '.scale' <<<"$focused_output_json")
scale_percent=$(awk -v value="$scale" 'BEGIN { printf "%.0f", value * 100 }')

if [[ "${1:-}" == "--menu" ]]; then
    choice=$(seq 80 5 200 | sed 's/$/%/' | rofi -dmenu -i -p "Scale (${scale_percent}%): ")
    [[ "$choice" =~ ^([0-9]+)%$ ]] || exit 0
    new_scale=$(awk -v percent="${BASH_REMATCH[1]}" 'BEGIN { printf "%.2f", percent / 100 }')
    hyprctl keyword monitor "$output_name,preferred,auto,$new_scale"
    exit 0
fi

jq -cn \
    --arg text "󰍹 ${scale_percent}%" \
    --arg tooltip "${output_name}: ${scale_percent}%\nClick to change scale" \
    '{text: $text, tooltip: $tooltip}'
