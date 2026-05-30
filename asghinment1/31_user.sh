#!/bin/bash

echo "Enter username:"
read username

if id "$username" >/dev/null 2>&1
then
    echo "User $username is valid."
else
    echo "User $username is not valid."
fi
