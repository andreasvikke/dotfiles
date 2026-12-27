#!/usr/bin/env bash
set -euo pipefail

mode="${1:-auto}"
case "$mode" in
    auto|mirror) ;;
    *) echo "Usage: $0 [auto|mirror]" >&2; exit 2 ;;
esac

# Include mirrored outputs, which are absent from the active-monitor list.
monitors=$(hyprctl monitors all -j)
mapfile -t outputs < <(jq -r '.[] | select(.disabled != true) | .name' <<<"$monitors")
((${#outputs[@]})) || exit 0

# Prefer the laptop panel, then the focused display, then a stable name order.
primary=$(jq -r '
    [.[] | select(.disabled != true)] |
    (map(select(.name | test("^(eDP|LVDS|DSI)-"))) | sort_by(.name) | first) //
    (map(select(.focused)) | first) // (sort_by(.name) | first) | .name
' <<<"$monitors")

for output in "${outputs[@]}"; do
    # Keep the current scale instead of undoing adjustments from the bar.
    scale=$(jq -r --arg name "$output" '.[] | select(.name == $name) | .scale // "auto"' <<<"$monitors")
    output_lua=$(jq -Rn --arg name "$output" '$name')
    primary_lua=$(jq -Rn --arg name "$primary" '$name')
    if [[ "$mode" == mirror && "$output" != "$primary" ]]; then
        hyprctl eval "hl.monitor({output=$output_lua,mode=\"preferred\",position=\"auto\",scale=$scale,mirror=$primary_lua})"
    else
        hyprctl eval "hl.monitor({output=$output_lua,mode=\"preferred\",position=\"auto\",scale=$scale,mirror=\"\"})"
    fi
done
