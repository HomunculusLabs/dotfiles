#!/bin/bash

# Create two temp files
art_file=$(mktemp)
info_file=$(mktemp)

# Get the ASCII art with color
cat /Users/t3rpz/.config/neofetch/custom_art.txt | lolcat -S 25 -p 2 > "$art_file"

# Get system info without ASCII
neofetch --off 2>/dev/null | tail -n +2 > "$info_file"

# Display side by side
paste "$art_file" "$info_file" | awk -F'\t' '{printf "%-80s %s\n", $1, $2}'

# Clean up
rm "$art_file" "$info_file"