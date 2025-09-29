#!/bin/bash

source "$HOME/.config/colors.sh"
source "$HOME/.config/icons.sh"

cpu_item=(
  script="$PLUGIN_DIR/stats.sh"
  update_freq=5
  label.color=$COLOR_WHITE
  label.font="CaskaydiaCove Nerd Font:Regular:12.0"
  icon.drawing=off
  label.padding_left=5
  label.padding_right=5
)

ram_item=(
  script="$PLUGIN_DIR/stats.sh"
  update_freq=5
  label.color=$COLOR_WHITE
  label.font="CaskaydiaCove Nerd Font:Regular:12.0"
  icon.drawing=off
  label.padding_left=5
  label.padding_right=5
)

sketchybar --add item cpu right \
  --set cpu "${cpu_item[@]}" \
  --subscribe cpu routine forced

sketchybar --add item ram right \
  --set ram "${ram_item[@]}" \
  --subscribe ram routine forced