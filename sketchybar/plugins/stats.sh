#!/bin/bash
cpu=$(top -l 1 | awk '/CPU usage/ {print $3}' | sed 's/%//')

# RAM Calculation for M1/M2 Processors
ram=$(vm_stat | grep "Pages active" | awk '{print $3}' | sed 's/\.//')
total=$(vm_stat | grep "Pages free" | awk '{print $3}' | sed 's/\.//')
ram_usage=$((ram * 4096 / 1024 / 1024)) # Convert to MB
ram_total=$((total * 4096 / 1024 / 1024)) # Convert to MB
ram_percent=$((100 * ram_usage / ram_total))

sketchybar --set cpu label="CPU: $cpu%" \
           --set ram label="RAM: $ram_percent%"