#!/bin/bash
# short script to control brightness of external monitor(s) without physical keys
# needs ddcutil to run, as well as to load some kernel module. 
# After installing ddcutil, reboot to see if the kernel module
# will be loaded automatically
#
# author: Leandro Meier

key=$1

# h is passed to query current brightness
# valid numerial options are integers between 10 and 100
case $key in
    h ) ddcutil getvcp 10 ;;
    ''|*[!0-9]*) echo invalid value ;;
    *)  if [ 10 -lt $key ] && [ $key -lt 100 ]; then 
          ddcutil setvcp 10 $key
        else
          echo invalid value
    fi
esac

