#!/bin/bash
CONFIG_DIR="${CONFIG_DIR:-$HOME/.config/sketchybar}"
source "$CONFIG_DIR/colors.sh"
source "$CONFIG_DIR/icons.sh"

BATT="$(pmset -g batt)"
PCT="$(echo "$BATT" | grep -Eo '[0-9]+%' | head -1 | tr -d '%')"
[ -z "$PCT" ] && exit 0

if echo "$BATT" | grep -q 'AC Power'; then
  ICON=$ICON_BOLT; COLOR=$GREEN
else
  if   [ "$PCT" -ge 88 ]; then ICON=$ICON_BAT_FULL
  elif [ "$PCT" -ge 63 ]; then ICON=$ICON_BAT_3Q
  elif [ "$PCT" -ge 38 ]; then ICON=$ICON_BAT_HALF
  elif [ "$PCT" -ge 13 ]; then ICON=$ICON_BAT_1Q
  else ICON=$ICON_BAT_EMPTY; fi

  if   [ "$PCT" -le 15 ]; then COLOR=$RED
  elif [ "$PCT" -le 30 ]; then COLOR=$ORANGE
  else COLOR=$GREEN; fi
fi

sketchybar --set "$NAME" icon="$ICON" icon.color=$COLOR label="${PCT}%"
