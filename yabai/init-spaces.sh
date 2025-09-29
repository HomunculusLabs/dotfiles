#!/usr/bin/env sh

# Yabai space initialization script
# This script should be run once to clean up excessive spaces and set up proper workspaces

echo "Starting yabai space cleanup and initialization..."

# First, destroy all existing spaces except the first one on each display
echo "Cleaning up excessive spaces..."

# Get all space IDs in reverse order (to avoid index shifting issues)
spaces=$(yabai -m query --spaces | jq -r 'reverse | .[].index')

# Keep track of which spaces to keep (first 6 on each display)
display1_count=0
display2_count=0

for space in $spaces; do
    space_info=$(yabai -m query --spaces --space $space)
    display=$(echo $space_info | jq -r '.display')
    
    if [ "$display" = "1" ]; then
        display1_count=$((display1_count + 1))
        if [ $display1_count -gt 6 ]; then
            echo "Destroying space $space on display 1"
            yabai -m space $space --destroy 2>/dev/null || true
        fi
    elif [ "$display" = "2" ]; then
        display2_count=$((display2_count + 1))
        if [ $display2_count -gt 6 ]; then
            echo "Destroying space $space on display 2"
            yabai -m space $space --destroy 2>/dev/null || true
        fi
    fi
done

# Now ensure we have exactly 6 spaces on each display
echo "Setting up proper workspace configuration..."

# Check display 1
display1_spaces=$(yabai -m query --displays --display 1 | jq -r '.spaces | length')
if [ $display1_spaces -lt 6 ]; then
    echo "Creating spaces on display 1..."
    yabai -m display --focus 1
    for i in $(seq $((display1_spaces + 1)) 6); do
        yabai -m space --create
        echo "Created space $i on display 1"
    done
fi

# Check if we have a second display
display_count=$(yabai -m query --displays | jq 'length')
if [ $display_count -gt 1 ]; then
    display2_spaces=$(yabai -m query --displays --display 2 | jq -r '.spaces | length')
    if [ $display2_spaces -lt 6 ]; then
        echo "Creating spaces on display 2..."
        yabai -m display --focus 2
        for i in $(seq $((display2_spaces + 1)) 6); do
            yabai -m space --create
            echo "Created space $i on display 2"
        done
    fi
fi

# Label the spaces for easier identification (optional)
echo "Labeling spaces..."
for i in $(seq 1 6); do
    yabai -m space $i --label "workspace-$i" 2>/dev/null || true
done

# If we have a second display, label its spaces too
if [ $display_count -gt 1 ]; then
    # Get the space indices for display 2
    display2_spaces=$(yabai -m query --displays --display 2 | jq -r '.spaces[]')
    counter=1
    for space in $display2_spaces; do
        if [ $counter -le 6 ]; then
            yabai -m space $space --label "ext-workspace-$counter" 2>/dev/null || true
            counter=$((counter + 1))
        fi
    done
fi

echo "Space initialization complete!"
echo "Display 1: $(yabai -m query --displays --display 1 | jq -r '.spaces | length') spaces"
if [ $display_count -gt 1 ]; then
    echo "Display 2: $(yabai -m query --displays --display 2 | jq -r '.spaces | length') spaces"
fi