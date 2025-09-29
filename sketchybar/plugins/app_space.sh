#!/bin/sh

sketchybar --set "$NAME" \
  background.drawing=$SELECTED \
  icon.highlight=$SELECTED \
  label.highlight=$SELECTED \
  update_freq=5 \
  click_script="sketchybar --update" \
  background.corner_radius=20
