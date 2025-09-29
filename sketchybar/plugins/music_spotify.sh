#!/bin/bash
source "$HOME/.config/colors.sh"
source "$HOME/.config/icons.sh"

# Get current Spotify state using osascript
SPOTIFY_JSON=$(osascript -e 'tell application "System Events"
    set spotifyRunning to (name of processes) contains "Spotify"
end tell

if spotifyRunning then
    tell application "Spotify"
        try
            set trackName to name of current track
            set trackArtist to artist of current track
            set playerState to player state as string
            return "{\"state\":\"" & playerState & "\",\"title\":\"" & trackName & "\",\"artist\":\"" & trackArtist & "\"}"
        on error
            return "{\"state\":\"stopped\"}"
        end try
    end tell
else
    return "{\"state\":\"stopped\"}"
end if' 2>/dev/null)

# Parse the JSON
if [ -n "$SPOTIFY_JSON" ] && [ "$SPOTIFY_JSON" != '{"state":"stopped"}' ]; then
  PLAYER_STATE=$(echo "$SPOTIFY_JSON" | jq -r '.state')
  CURRENT_SONG=$(echo "$SPOTIFY_JSON" | jq -r '.title')
  CURRENT_ARTIST=$(echo "$SPOTIFY_JSON" | jq -r '.artist')
  
  if [ "$PLAYER_STATE" = "playing" ]; then
    sketchybar --set $NAME drawing=on icon=$ICON_MUSIC icon.color=$COLOR_WHITE label="$CURRENT_ARTIST - $CURRENT_SONG"
  else
    sketchybar --set $NAME drawing=on icon=$ICON_MUSIC icon.color=$COLOR_WHITE label="Paused: $CURRENT_SONG"
  fi
else
  sketchybar --set $NAME drawing=on icon=$ICON_MUSIC icon.color=$COLOR_WHITE label="No media is available"
fi