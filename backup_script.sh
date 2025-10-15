#!/bin/bash

# Script to create a backup of a file with a random name
# Usage: ./backup_script.sh <filename>

# Check if a filename is provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <filename>"
    exit 1
fi

original_file="$1"

# Check if the file exists
if [ ! -f "$original_file" ]; then
    echo "Error: File '$original_file' does not exist."
    exit 1
fi

# Generate a random filename for the backup in /tmp with .bak suffix
random_name=$(mktemp --suffix=.bak)

# Create the backup copy
cp "$original_file" "$random_name"

echo "Backup of '$original_file' created as '$random_name'"