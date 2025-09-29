#!/bin/bash

# Cycle through 100, 85, 70, 55, then back to 100
STEPS=(1.0 0.85 0.7 0.55)
CURRENT_OPACITY=$(yabai -m query --windows --window | jq '.opacity')
NEXT_OPACITY=${STEPS[0]}

for i in "${!STEPS[@]}"; do
  if (( $(echo "$CURRENT_OPACITY == ${STEPS[$i]}" | bc -l) )); then
    NEXT_INDEX=$(( (i + 1) % ${#STEPS[@]} ))
    NEXT_OPACITY=${STEPS[$NEXT_INDEX]}
    break
  fi
done

yabai -m window --opacity "$NEXT_OPACITY"
