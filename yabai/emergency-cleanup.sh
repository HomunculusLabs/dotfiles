#!/usr/bin/env sh

# Emergency cleanup script to remove excessive spaces
# This will keep only the first 6 spaces on each display

echo "EMERGENCY SPACE CLEANUP - This will remove all but 6 spaces per display"
echo "Current space count: $(yabai -m query --spaces | jq 'length')"
echo ""
echo "Press Ctrl+C to cancel, or wait 5 seconds to continue..."
sleep 5

# Get all space indices in reverse order to avoid shifting issues
spaces=$(yabai -m query --spaces | jq -r 'reverse | .[].index')

echo "Starting cleanup..."
destroyed=0

for space in $spaces; do
    # Skip the first 6 spaces on display 1 (spaces 1-6)
    if [ $space -le 6 ]; then
        continue
    fi
    
    # Skip the first 6 spaces on display 2 (spaces 568-573)
    if [ $space -ge 568 ] && [ $space -le 573 ]; then
        continue
    fi
    
    # Destroy all other spaces
    echo -n "Destroying space $space... "
    if yabai -m space $space --destroy 2>/dev/null; then
        echo "done"
        destroyed=$((destroyed + 1))
    else
        echo "failed (might have windows)"
    fi
    
    # Add a small delay every 10 spaces to avoid overwhelming the system
    if [ $((destroyed % 10)) -eq 0 ]; then
        sleep 0.1
    fi
done

echo ""
echo "Cleanup complete! Destroyed $destroyed spaces"
echo "Final space count: $(yabai -m query --spaces | jq 'length')"
echo ""
echo "Restarting yabai to ensure clean state..."
yabai --restart-service

echo "Done! Your system should now be responsive again."