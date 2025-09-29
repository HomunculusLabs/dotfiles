#!/bin/bash

# Show colored ASCII art
cat /Users/t3rpz/.config/neofetch/custom_art.txt | lolcat -S 25 -p 2

# Show system info without ASCII art
echo ""
neofetch --config /Users/t3rpz/.config/neofetch/config.conf --ascii_distro off | tail -n +2