#!/bin/bash

# Toggle hypridle so the screen does not lock, dim, or sleep while presenting.
if pgrep -x hypridle >/dev/null; then
  pkill -x hypridle
  notify-send -u normal -t 5000 "Presentation mode enabled" "Idle lock disabled"
else
  hypridle >/dev/null 2>&1 &
  notify-send -u normal -t 5000 "Presentation mode disabled" "Idle lock enabled"
fi
