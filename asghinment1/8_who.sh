#!/bin/bash
# Script: who_save.sh
# Purpose: Display logged-in users and save the output to a file

# Output file name
output_file="users.txt"

who_result=$(who)

echo "$who_result" > "$output_file"

cat "$output_file"
