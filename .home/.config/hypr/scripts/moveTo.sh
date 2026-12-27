#!/usr/bin/env bash
set -euo pipefail
workspace="${1:-}"
[[ "$workspace" =~ ^([1-9]|10)$ ]] || exit 2
hyprctl eval "local workspace=hl.get_active_workspace(); if workspace then for _,window in ipairs(hl.get_workspace_windows(workspace)) do hl.dispatch(hl.dsp.window.move({window=window,workspace=$workspace,follow=false})) end; hl.dispatch(hl.dsp.focus({workspace=$workspace})) end"
