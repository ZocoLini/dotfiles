#!/bin/sh
# Switch to a random wallpaper every 6 hours (hyprpaper.conf sets the first one)
while sleep 6h; do
  hyprctl hyprpaper wallpaper ",$(find ~/.config/hypr/wallpapers -type f | shuf -n 1)"
done
