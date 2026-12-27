#!/usr/bin/env bash
set -euo pipefail
output_dir="$HOME/Pictures/screenshots"
mkdir -p "$output_dir"
file="$output_dir/Screenshot-$(date +%F_%H-%M-%S).png"
if [[ "${1:-}" == region ]]; then
    region=$(slurp) || exit 0
    grim -g "$region" "$file"
else
    grim "$file"
fi
wl-copy < "$file"
notify-send "Screenshot saved" "$file"
