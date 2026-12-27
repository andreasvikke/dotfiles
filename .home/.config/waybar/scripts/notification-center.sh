#!/usr/bin/env bash
set -euo pipefail

if ! pgrep -x swaync >/dev/null; then
    swaync >/tmp/swaync.log 2>&1 &
    for _ in {1..20}; do
        pgrep -x swaync >/dev/null && break
        sleep 0.05
    done
fi

swaync-client -t
