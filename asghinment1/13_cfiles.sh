#!/bin/bash

# Compile hello.c
gcc a.c -o hello

# Run executable if compilation succeeds
if [ $? -eq 0 ]; then
    ./hello
else
    echo "Compilation failed"
fi
