for file in *; do
    # Only process regular files (skip directories)
    if [ -f "$file" ]; then
        # Convert filename to lowercase
        lowerfile=$(echo "$file" | tr 'A-Z' 'a-z')

        # Only rename if the lowercase name is different
        if [ "$file" != "$lowerfile" ]; then
            mv "$file" "$lowerfile"
            echo "Renamed '$file' -> '$lowerfile'"
        fi
    fi
done
