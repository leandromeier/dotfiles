#!/usr/bin/env bash
# takes an argument (up / down) and executes
# brightnessctl +/-5%, if the final value is in range (lowerBound, upperBound)
# values outside that range are ignored, as is all input besides up/down
#
# author: Leandro Meier

signal=$1
lowerBound=5
upperBound=80

## current and max brightness
cur=$(brightnessctl get 2>/dev/null) || { echo "Error: brightnessctl failed"; exit 1; }
max=$(brightnessctl max 2>/dev/null) || { echo "Error: Could not read max brightness"; exit 1; }
# Current percentage (integer)
pct=$(( cur * 100 / max ))
# Round to nearest multiple of 5
rounded=$(( (pct + 2) / 5 * 5 ))

if [[ "$signal" == "down" ]]; then
  target=$((rounded - 5))
  echo "down"
  if [ "$target" -ge "$lowerBound" ]; then
    echo "adjusting"
    brightnessctl set $target%                        #brightness down
  fi
fi
if [[ "$signal" == "up" ]]; then
  target=$((rounded + 5))
  echo "down"
  if [ "$target" -le "$upperBound" ]; then
    echo "adjusting"
    brightnessctl set $target%                        #brightness up
  fi
fi
