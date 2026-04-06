#!/bin/bash

url="$1"

while true; do
    wget -c "$url"
    if [ $? -eq 0 ]; then
        echo "successfully download file. the url: $url"
        break
    else
        echo "download fail, restarting..."
    fi
done
