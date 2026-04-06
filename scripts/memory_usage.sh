#!/bin/bash

free -m | awk '/^Mem:/ {print $2"/"$3" "}'
