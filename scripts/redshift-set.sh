#!/bin/bash

#xrandr --output HDMI-A-0 --gamma 1:1:1
xrandr --output eDP --gamma 1:1:1

if [ "$1" == "open" ]; then
    redshift -O 4000K
    xrandr --output HDMI-A-0 --gamma 1:1:1
else
#    xrandr --output HDMI-A-0 --gamma 1:1:1
    xrandr --output eDP --gamma 1:1:1
fi
