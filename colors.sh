#!/bin/bash

# Gruvbox-inspired color scheme for sketchybar
# Based on the Gruvbox dark theme with custom adjustments

# Helper function to convert colors with optional opacity
# Usage: getcolor <color_name> [opacity]
getcolor() {
  local color=$1
  local opacity=${2:-100}

  # Convert opacity percentage to hex (0-100 -> 00-FF)
  local alpha=$(printf '%02x' $((opacity * 255 / 100)))

  case $color in
    # Base colors
    black)       echo "0x${alpha}1d2021" ;;
    trueblack)   echo "0x${alpha}000000" ;;
    red)         echo "0x${alpha}cc241d" ;;
    green)       echo "0x${alpha}98971a" ;;
    yellow)      echo "0x${alpha}d79921" ;;
    blue)        echo "0x${alpha}458588" ;;
    magenta)     echo "0x${alpha}b16286" ;;
    cyan)        echo "0x${alpha}689d6a" ;;
    white)       echo "0x${alpha}ebdbb2" ;;

    # Bright colors
    brightblack)   echo "0x${alpha}928374" ;;
    brightred)     echo "0x${alpha}fb4934" ;;
    brightgreen)   echo "0x${alpha}b8bb26" ;;
    brightyellow)  echo "0x${alpha}fabd2f" ;;
    brightblue)    echo "0x${alpha}83a598" ;;
    brightmagenta) echo "0x${alpha}d3869b" ;;
    brightcyan)    echo "0x${alpha}8ec07c" ;;
    brightwhite)   echo "0x${alpha}fbf1c7" ;;

    # Background colors
    bg0)         echo "0x${alpha}282828" ;;
    bg1)         echo "0x${alpha}3c3836" ;;
    bg2)         echo "0x${alpha}504945" ;;
    bg3)         echo "0x${alpha}665c54" ;;

    # Foreground colors
    fg0)         echo "0x${alpha}fbf1c7" ;;
    fg1)         echo "0x${alpha}ebdbb2" ;;
    fg2)         echo "0x${alpha}d5c4a1" ;;
    fg3)         echo "0x${alpha}bdae93" ;;

    *)           echo "0x${alpha}ebdbb2" ;;  # Default to white
  esac
}

# Standard color definitions (full opacity)
COLOR_BLACK=$(getcolor black 100)
COLOR_WHITE=$(getcolor white 100)
COLOR_RED=$(getcolor red 100)
COLOR_GREEN=$(getcolor green 100)
COLOR_YELLOW=$(getcolor yellow 100)
COLOR_BLUE=$(getcolor blue 100)
COLOR_MAGENTA=$(getcolor magenta 100)
COLOR_CYAN=$(getcolor cyan 100)

# Bright colors
COLOR_BLACK_BRIGHT=$(getcolor brightblack 100)
COLOR_RED_BRIGHT=$(getcolor brightred 100)
COLOR_GREEN_BRIGHT=$(getcolor brightgreen 100)
COLOR_YELLOW_BRIGHT=$(getcolor brightyellow 100)
COLOR_BLUE_BRIGHT=$(getcolor brightblue 100)
COLOR_MAGENTA_BRIGHT=$(getcolor brightmagenta 100)
COLOR_CYAN_BRIGHT=$(getcolor brightcyan 100)
COLOR_WHITE_BRIGHT=$(getcolor brightwhite 100)

# Background colors
COLOR_BG0=$(getcolor bg0 100)
COLOR_BG1=$(getcolor bg1 100)
COLOR_BG2=$(getcolor bg2 100)
COLOR_BG3=$(getcolor bg3 100)

# Foreground colors
COLOR_FG0=$(getcolor fg0 100)
COLOR_FG1=$(getcolor fg1 100)
COLOR_FG2=$(getcolor fg2 100)
COLOR_FG3=$(getcolor fg3 100)

# UI element colors
TRANSPARENT=0x00000000
BAR_COLOR=$(getcolor bg0 90)
ICON_COLOR=$(getcolor white 100)
LABEL_COLOR=$(getcolor white 100)
HIGHLIGHT=$(getcolor yellow 100)
BACKGROUND=$(getcolor bg1 100)
FOREGROUND=$(getcolor fg1 100)

# Export all colors for use in other scripts
export COLOR_BLACK COLOR_WHITE COLOR_RED COLOR_GREEN COLOR_YELLOW COLOR_BLUE COLOR_MAGENTA COLOR_CYAN
export COLOR_BLACK_BRIGHT COLOR_RED_BRIGHT COLOR_GREEN_BRIGHT COLOR_YELLOW_BRIGHT COLOR_BLUE_BRIGHT COLOR_MAGENTA_BRIGHT COLOR_CYAN_BRIGHT COLOR_WHITE_BRIGHT
export COLOR_BG0 COLOR_BG1 COLOR_BG2 COLOR_BG3
export COLOR_FG0 COLOR_FG1 COLOR_FG2 COLOR_FG3
export TRANSPARENT BAR_COLOR ICON_COLOR LABEL_COLOR HIGHLIGHT BACKGROUND FOREGROUND
