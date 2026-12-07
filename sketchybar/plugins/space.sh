#!/bin/bash
CONFIG_DIR="${CONFIG_DIR:-$HOME/.config/sketchybar}"
source "$CONFIG_DIR/colors.sh"

SID="${1:-${NAME#space.}}"
FOCUSED="${FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused)}"

if [ "$SID" = "$FOCUSED" ]; then
  # Active: orange square with dark number
  sketchybar --set "$NAME" background.drawing=on icon.color=$BG
else
  # Inactive: no background, bright number if it has windows, dim if empty
  if aerospace list-workspaces --monitor all --empty no | grep -qx "$SID"; then
    COLOR=$FG
  else
    COLOR=$DIM
  fi
  sketchybar --set "$NAME" background.drawing=off icon.color=$COLOR
fi
