#!/bin/bash

# Take user input for two files
echo "Enter first file name:"
read f1

echo "Enter second file name:"
read f2

# Create the files
touch "$f1" "$f2"

# Take some content input for both files
echo "Enter content for $f1:"
read c1
echo "$c1" > "$f1"

echo "Enter content for $f2:"
read c2
echo "$c2" > "$f2"

# Sort file names
sorted_files=$(echo -e "$f1\n$f2" | sort)

echo "Sorted file names:"
echo "$sorted_files"

# Create new file from user input
echo "Enter new file name to store combined content:"
read newfile

# Combine contents into new file
cat "$f1" "$f2" > "$newfile"

echo "Combined content saved in $newfile"
