#!/bin/bash
today=$(date +%Y-%m-%d)
for file in *.jpg; do
    if [ -f "$file" ]; then
        mv "$file" "${today}-${file}"
        echo "Renamed $file to ${today}-${file}"
    fi
done
