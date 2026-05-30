#!/bin/bash

# File name
filename="logged_users.txt"

# Store logged-in users into the file
who > $filename

echo "List of logged-in users has been saved in $filename"
