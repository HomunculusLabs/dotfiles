#!/bin/bash

# Run neofetch with our custom colored ASCII art
# The trick is to use neofetch's built-in functionality but override the ASCII source

# First, let's run our colored script and capture its output
ASCII_ART=$(/Users/t3rpz/.config/neofetch/gruvbox_simple.sh)

# Create a temporary file with the colored ASCII
temp_ascii=$(mktemp)
echo "$ASCII_ART" > "$temp_ascii"

# Run neofetch with the colored ASCII file
neofetch --source "$temp_ascii" --ascii_colors 6

# Cleanup
rm "$temp_ascii"