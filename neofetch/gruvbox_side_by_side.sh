#!/bin/bash

# Create temp files
art_file=$(mktemp)
info_file=$(mktemp)

# Get the Gruvbox ASCII art
/Users/t3rpz/.config/neofetch/gruvbox_simple.sh > "$art_file"

# Get system info without ASCII
neofetch --off 2>/dev/null | tail -n +2 > "$info_file"

# Display side by side with proper spacing
paste "$art_file" "$info_file" | awk -F'\t' '{printf "%-80s %s\n", $1, $2}'

# Cleanup
rm "$art_file" "$info_file"