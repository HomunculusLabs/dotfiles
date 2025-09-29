#!/bin/bash
PLUG="$HOME/.config/sketchybar/plugins/app_icon.sh"

current_space=$(yabai -m query --spaces --display \
                | jq -r 'map(select(.focused == 1))[0].index')

for sid in $(seq 1 10); do
  # get all windows on that space
  windows=$(yabai -m query --windows --space "$sid" 2>/dev/null)
  count=$(echo "$windows" | jq 'length // 0')

  if [ "$count" -eq 0 ]; then
    icon="👻"
  else
    # grab the first app’s icon
    app=$(echo "$windows" | jq -r '.[0].app')
    title=$(echo "$windows" | jq -r '.[0].title')
    icon=$($PLUG "$app" "$title")
  fi

  # set ONLY the icon—never draw a background
  sketchybar --set space.$sid \
    icon="$icon" \
    icon.color=$COLOR_WHITE \
    background.drawing=off
done
