#!/bin/bash

apache="https://www.apache.org/licenses/LICENSE-2.0.txt"
gpl1="https://www.gnu.org/licenses/old-licenses/gpl-1.0.txt"
gpl2="https://www.gnu.org/licenses/old-licenses/gpl-2.0.txt"
gpl3="https://www.gnu.org/licenses/gpl-3.0.txt"

if [[ "$1" == "apache-2" ]] then
    wget $apache -o LICENSE
elif [[ "$1" == "gpl-1" ]] then
    wget $gpl1 -o LICENSE
elif [[ "$1" == "gpl-2" ]] then
    wget $gpl2 -o LICENSE
elif [[ "$1" == "gpl-3" ]] then
    wget $gpl3 -o LICENSE
else
    echo "not found any license"
fi
