#!/bin/bash

# Create temporary file for neofetch output
tmpfile=$(mktemp)

# Run neofetch with no ASCII to get system info
neofetch --off > "$tmpfile"

# Get the colored ASCII art
ascii_art=$(cat /Users/t3rpz/.config/neofetch/custom_art.txt | lolcat -S 25 -p 2)

# Combine them side by side
paste <(echo "$ascii_art") <(tail -n +2 "$tmpfile") | column -s $'\t' -t

# Clean up
rm "$tmpfile"