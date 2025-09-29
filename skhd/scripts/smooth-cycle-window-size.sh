#!/bin/bash

# Get current window ID
WINDOW_ID=$(yabai -m query --windows --window | jq '.id')

# File to store current size state
STATE_FILE="/tmp/window_size_state_$WINDOW_ID"

# Check if window is floating
IS_FLOATING=$(yabai -m query --windows --window | jq '.["is-floating"]')

# Read current state (default to -1 if doesn't exist)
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

# Function to animate size change
animate_to_size() {
    local grid=$1
    # First, make window slightly transparent for visual feedback
    yabai -m window --opacity 0.95
    
    # Apply the new size
    yabai -m window --grid "$grid"
    
    # Restore opacity after a brief moment
    ( sleep 0.1 && yabai -m window --opacity 1.0 ) &
}

# Apply the appropriate size with animation
case $NEXT_STATE in
    0)
        # 50% size
        animate_to_size "4:4:1:1:2:2"
        ;;
    1)
        # 60% size  
        animate_to_size "10:10:2:2:6:6"
        ;;
    2)
        # 70% size
        animate_to_size "10:10:1:1:8:8"
        ;;
    3)
        # 80% size
        animate_to_size "5:5:0:0:5:5"
        ;;
esac

# Save the new state
echo "$NEXT_STATE" > "$STATE_FILE"

# Optional: Play a subtle sound (if you have afplay)
# afplay /System/Library/Sounds/Pop.aiff 2>/dev/null &