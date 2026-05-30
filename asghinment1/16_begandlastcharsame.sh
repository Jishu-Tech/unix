#!/bin/bash

# Take file name from user
echo "Enter file name:"
read file

# Check if file exists
if [ ! -f "$file" ]; then
    echo "File not found!"
    exit 1
fi

echo "Words whose first and last characters are same:"

# Read file word by word
for word in $(cat "$file")
do
    first=${word:0:1}
    last=${word: -1}

    if [ "$first" = "$last" ]; then
        echo "$word"
    fi
done
