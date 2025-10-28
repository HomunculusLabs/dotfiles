#!/bin/bash

# Show colored ASCII art
cat "$HOME/.config/neofetch/custom_art.txt" | lolcat -S 25 -p 2

# Show system info without ASCII art
echo ""
neofetch --config "$HOME/.config/neofetch/config.conf" --ascii_distro off | tail -n +2