#!/bin/sh
# tmux "d" dotfiles menu replacement
f="$(printf '%s\n' ~/dotfiles/kitty/kitty.conf ~/dotfiles/hypr/hyprland.lua ~/dotfiles/tmux/.tmux.conf ~/.zshrc | fzf --prompt='Edit: ' --reverse --border)" || exit 0
[ -n "$f" ] && exec nvim "$f"
