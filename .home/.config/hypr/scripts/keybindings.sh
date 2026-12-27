#!/usr/bin/env bash
set -euo pipefail
hyprctl binds -j | jq -r '.[] | select(.description != "") | "\(.description)  [\(.key)]"' | rofi -dmenu -i -p "Keybindings"
