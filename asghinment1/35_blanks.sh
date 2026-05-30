#!/bin/bash

echo "Enter a sentence:"
read sentence

# Count spaces (blanks)
count=$(echo "$sentence" | grep -o " " | wc -l)

echo "Number of blank spaces: $count"
