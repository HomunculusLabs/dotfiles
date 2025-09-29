#!/bin/bash
source "$HOME/.config/colors.sh"
source "$HOME/.config/icons.sh"

# Handle both media_change and spotify_change events
if echo "$INFO" | jq -e '."Player State"' >/dev/null 2>&1; then
  # Spotify event format
  PLAYER_STATE="$(echo "$INFO" | jq -r '."Player State" | tr "[:upper:]" "[:lower:]"')"
  CURRENT_ARTIST="$(echo "$INFO" | jq -r '.Artist')"
  CURRENT_SONG="$(echo "$INFO" | jq -r '.Name')"
else
  # Standard media_change format
  PLAYER_STATE="$(echo "$INFO" | jq -r '.state')"
  CURRENT_ARTIST="$(echo "$INFO" | jq -r '.artist')"
  CURRENT_SONG="$(echo "$INFO" | jq -r '.title')"
fi

if [ "$PLAYER_STATE" = "playing" ]; then
  sketchybar --set $NAME drawing=on icon=$ICON_MUSIC icon.color=$COLOR_WHITE label="$CURRENT_SONG"
else
  sketchybar --set $NAME drawing=on icon=$ICON_MUSIC icon.color=$COLOR_WHITE label="No media is available"
fi

# Mus() {
#   if [[ "$PLAYER_STATE" != "playing" ]]; then
#     sketchybar --set $NAME drawing =off
#   fi
# }
