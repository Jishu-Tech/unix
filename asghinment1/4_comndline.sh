#!/bin/bash

# Print the name of the script
echo "Program name: $0"

# Loop through all arguments
for arg in "$@"; do
    echo "$arg"
done
