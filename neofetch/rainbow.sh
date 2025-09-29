#!/bin/bash

# Show the rainbow ASCII art
cat /Users/t3rpz/.config/neofetch/custom_art.txt | lolcat

# Show the system info
echo ""
neofetch --config none --off 2>/dev/null | tail -n +2