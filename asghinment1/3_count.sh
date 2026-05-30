
#!/bin/bash

echo "Enter text (press Ctrl+D when done):"

# Read input from stdin into a variable
input=$(cat)

# Count lines
lines=$(echo "$input" | wc -l)

# Count words
words=$(echo "$input" | wc -w)

# Print nicely
echo "Lines: $lines"
echo "Words: $words"
