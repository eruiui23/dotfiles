#!/bin/bash

# kitty tmux new-session \; run-shell ~/.tmux/plugins/tmux-resurrect/scripts/restore.sh &
kitty herdr &
~/dotfiles/scripts/herdr-auto-restore.sh &

sleep 3
# ~/.config/i3/anti-steal-focus.py &
~/scripts/unload.sh
~/scripts/change_wallpaper.sh &
~/scripts/temp_control.sh &
# ~/scripts/dualmonitor-xiaomi.sh &
# APP Startup
~/.local/share/zen/zen &
# sleep 1
 nemo &
# sleep 1
spotify &
# # Flatpaks and others
flatpak run com.discordapp.Discord &
# sleep 1
obsidian &
zapfast &
# anki &
