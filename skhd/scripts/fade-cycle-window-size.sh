#!/bin/bash

# Get current window ID and info
WINDOW_INFO=$(yabai -m query --windows --window)
WINDOW_ID=$(echo "$WINDOW_INFO" | jq '.id')
APP_NAME=$(echo "$WINDOW_INFO" | jq -r '.app')

# File to store current size state
STATE_FILE="/tmp/window_size_state_$WINDOW_ID"

# Check if window is floating
IS_FLOATING=$(echo "$WINDOW_INFO" | jq '.["is-floating"]')

# Read current state
if [ -f "$STATE_FILE" ]; then
    CURRENT_STATE=$(cat "$STATE_FILE")
else
    CURRENT_STATE=-1
fi

# If window is not floating, make it float first
if [ "$IS_FLOATING" = "false" ]; then
    yabai -m window --toggle float
    CURRENT_STATE=-1
fi

# Calculate next state (cycle 0-3)
NEXT_STATE=$(( (CURRENT_STATE + 1) % 4 ))

# Define grid sizes
declare -a GRIDS=("4:4:1:1:2:2" "10:10:2:2:6:6" "10:10:1:1:8:8" "5:5:0:0:5:5")
declare -a SIZES=("50%" "60%" "70%" "80%")

# Fade out
yabai -m window --opacity 0.3

# Change size
yabai -m window --grid "${GRIDS[$NEXT_STATE]}"

# Fade back in
for opacity in 0.4 0.5 0.6 0.7 0.8 0.9 1.0; do
    yabai -m window --opacity $opacity
    sleep 0.02
done

# Save state
echo "$NEXT_STATE" > "$STATE_FILE"

# Show size notification (requires terminal-notifier)
if command -v terminal-notifier >/dev/null 2>&1; then
    terminal-notifier -title "$APP_NAME" -message "Window resized to ${SIZES[$NEXT_STATE]}" -timeout 1 2>/dev/null
fi