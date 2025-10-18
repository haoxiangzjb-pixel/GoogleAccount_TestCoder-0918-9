#!/bin/bash

# Script to simulate PowerShell functionality using bash
# Generates a random filename and saves process list to that file

# Generate a random filename (similar to PowerShell's GetRandomFileName())
random_name=$(openssl rand -hex 8)
filename="${random_name}.txt"

# Get the list of processes and save to the file
ps aux > "$filename"

echo "Process list saved to $filename"