#!/bin/sh

choice=$(
    printf '%s\n' \
        "Alacritty" \
        "Safari" \
        "Finder" \
        "System Settings" |
    pickit -d -w500x200
)

[ -z "$choice" ] && exit 0

case "$choice" in
    "Alacritty")       open -a "Alacritty" ;;
    "Safari")          open -a "Safari" ;;
    "Finder")          open -a "Finder" ;;
    "System Settings") open -a "System Settings" ;;
esac
