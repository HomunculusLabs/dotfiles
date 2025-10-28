#!/bin/bash

# Display colored ASCII art
cat "$HOME/.config/neofetch/custom_art.txt" | lolcat -S 23 -p 3

# Add some spacing
echo ""

# Run neofetch without ASCII art
neofetch --off | tail -n +2