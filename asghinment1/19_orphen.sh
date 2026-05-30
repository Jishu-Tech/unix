#!/bin/bash

echo "Parent PID: $$"

# Create child process
(
    echo "Child process started. PID: $$"
    echo "Child's Parent PID (before): $PPID"

    sleep 10

    echo "Child still running after parent exit..."
    echo "New Parent PID (after orphaning): $PPID"

    sleep 20
) &

# Give child time to start
sleep 2

echo "Parent exiting now..."
exit 0
