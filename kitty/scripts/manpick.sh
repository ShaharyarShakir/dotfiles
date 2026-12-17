#!/bin/sh
compgen_list() { for d in $(echo "$PATH" | tr ':' ' '); do ls "$d" 2>/dev/null; done; }
c="$(compgen_list | grep -E '^[a-zA-Z0-9_.-]+$' | sort -u | fzf --preview 'man {} 2>/dev/null | col -bx | head -100' --preview-window=right:70%)" || exit 0
[ -n "$c" ] && exec man "$c"
