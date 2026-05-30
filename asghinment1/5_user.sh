#!/bin/bash

# Ask for username
read -p "Enter username: " username

# Search for the user in /etc/passwd
userinfo=$(grep "^$username:" /etc/passwd)

# Check if the user exists
if [ -z "$userinfo" ]; then
    echo "User '$username' not found."
else
    # Display the full line from /etc/passwd
    echo "User information:"
    echo "$userinfo"

    # Optional: split into fields for clarity
    IFS=':' read -r uname passwd uid gid desc home shell <<< "$userinfo"
    echo "Username: $uname"
    echo "User ID (UID): $uid"
    echo "Group ID (GID): $gid"
    echo "Full name / Description: $desc"
    echo "Home directory: $home"
    echo "Shell: $shell"

fi
