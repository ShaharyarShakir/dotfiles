#!/bin/sh
# sessionx replacement: pick a zoxide directory, open it in a new kitty tab
# (or jump to the existing tab with that title).
set -eu
dir="$(zoxide query -l | fzf --prompt='Project: ' --reverse --border)" || exit 0
[ -n "$dir" ] || exit 0
name="$(basename "$dir")"
if kitten @ focus-tab --match "title:^$name\$" 2>/dev/null; then exit 0; fi
kitten @ launch --type=tab --cwd="$dir" --tab-title="$name" >/dev/null
