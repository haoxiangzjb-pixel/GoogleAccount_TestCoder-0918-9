#!/bin/bash

# Generate a random filename
random_name=$(mktemp --suffix=.sh)
echo "Saving memory usage to random file: $random_name"

# Execute the memory check script and save output to the random file
./memory_check_script.sh > "$random_name"

# Make the output file executable
chmod +x "$random_name"

echo "Memory usage has been saved to $random_name"
echo "File contents:"
cat "$random_name"