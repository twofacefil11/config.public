#!/usr/bin/env bash

CONFIG="$HOME/.config/waybar/config.jsonc"

restart_waybar() {
  pkill waybar
  # Small delay to avoid race conditions
  sleep 0.2
  waybar >/dev/null 2>&1 &
}

# Start Waybar if not running
pgrep waybar >/dev/null || restart_waybar

echo "Watching $CONFIG for changes..."

inotifywait -m -e close_write,move,create "$CONFIG" | while read -r _; do
  echo "Waybar config changed — restarting Waybar"
  restart_waybar
done

