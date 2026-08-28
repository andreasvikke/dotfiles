#!/bin/bash

# Toggle hypridle so the screen does not lock, dim, or sleep while presenting.
if pgrep -x hypridle >/dev/null; then
  pkill -x hypridle
  hyprctl notify -1 5000 "rgb(ffaa00)" "Presentation mode enabled: idle lock disabled"
else
  hypridle >/dev/null 2>&1 &
  hyprctl notify -1 5000 "rgb(00cc66)" "Presentation mode disabled: idle lock enabled"
fi
