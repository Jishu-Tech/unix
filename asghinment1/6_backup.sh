#!/bin/bash

# Name of backup file
output="backup"

# Create/empty the backup file
"$output"

# Loop through all files in current directory
for file in *; do
    # Check if it is a regular file
    if [ -f "$file" ]; then

        # Get file size in bytes
        size=$(stat -c %s "$file")

        # Get file permissions
        perms=$(stat -c %A "$file")

        # Store name, size and permissions in backup file
        echo "$file $size $perms" >> "$output"
    fi
done

echo "Backup created successfully in file: $output"
