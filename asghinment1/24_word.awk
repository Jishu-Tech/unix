#!/bin/bash

echo "Enter the word to search:"
read word

echo "Enter the file name:"
read file

awk -v w="$word" '
{
    for(i=1; i<=NF; i++)
    {
        if($i == w)
            count++
    }
}
END {
    print "Number of occurrences of", w, "=", count
}' "$file"
