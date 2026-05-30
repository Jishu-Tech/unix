#!/bin/bash

# Root directory (⚠️ change this carefully)
ROOT_DIR="/home/jishu/Desktop/test"

# Safety check (prevent accidental full system deletion)
if [ "$ROOT_DIR" = "/" ]; then
    echo "ERROR: Refusing to run on root directory /"
    echo "Set ROOT_DIR to a safe folder."
    exit 1
fi

# Delete .tmp files not accessed in last 15 days
find "$ROOT_DIR" -type f -name "*.tmp" -atime +15 -print -delete

# OR (more commonly used: not modified in last 15 days)
# find "$ROOT_DIR" -type f -name "*.tmp" -mtime +15 -print -delete
