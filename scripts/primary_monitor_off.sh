#! /bin/bash
# turn primary monitor off/on if external monitor is detected
#
# author: Leandro Meier

if [[ $(swaymsg output eDP-1 --raw | jq .[0].success) -eq "false" ]]; then
      swaymsg output eDP-1 enable
fi
if [[ $(swaymsg output DP-3 --raw | jq .[0].success) -eq "true" ]]; then
      #swaymsg output eDP-1 disable
      swaymsg output eDP-1 toggle
fi
