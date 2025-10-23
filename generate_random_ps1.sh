#!/bin/bash

# Generate a random filename with .ps1 extension
random_name=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 12 | head -n 1).ps1

# Copy the PowerShell script content to the random-named file
cp /workspace/get_user_info.ps1 /workspace/$random_name

echo "PowerShell script with user information saved to: $random_name"

# List the file to confirm
ls -la /workspace/$random_name