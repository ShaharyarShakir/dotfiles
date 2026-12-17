#!/bin/sh
# Open a new kitty OS window in the cwd of the focused kitty window (if any).
dir=""
win="$(hyprctl activewindow -j 2>/dev/null)"
if [ "$(printf '%s' "$win" | jq -r '.class // empty')" = "kitty" ]; then
    pid="$(printf '%s' "$win" | jq -r '.pid')"
    dir="$(kitten @ --to "unix:@kitty-$pid" ls 2>/dev/null | jq -r '
        [.[] | select(.is_focused)] | first // empty
        | [.tabs[] | select(.is_focused)] | first // empty
        | [.windows[] | select(.is_focused)] | first // empty
        | .cwd // empty')"
fi
if [ -n "$dir" ] && [ -d "$dir" ]; then
    exec kitty --directory "$dir"
fi
exec kitty
