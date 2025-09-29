#!/bin/bash

# Display colored ASCII art
cat /Users/t3rpz/.config/neofetch/custom_art.txt | lolcat -f -S 25 -p 2

# Small spacing
echo ""

# Display system info without ASCII
neofetch --off 2>/dev/null | grep -v "^$" | tail -n +2