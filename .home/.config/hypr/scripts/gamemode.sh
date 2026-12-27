#!/usr/bin/env bash
set -euo pipefail
state_dir="${XDG_RUNTIME_DIR:-/tmp}/hypr-gamemode-$UID"
mkdir -p "$state_dir"
if [[ -f "$state_dir/enabled" ]]; then
    hyprctl reload
    rm -f "$state_dir/enabled"
    notify-send "Gamemode deactivated" "Desktop effects restored"
else
    hyprctl eval 'hl.config({animations={enabled=false},decoration={shadow={enabled=false},blur={enabled=false},rounding=0},general={gaps_in=0,gaps_out=0,border_size=1}})'
    touch "$state_dir/enabled"
    notify-send "Gamemode activated" "Desktop effects disabled"
fi
