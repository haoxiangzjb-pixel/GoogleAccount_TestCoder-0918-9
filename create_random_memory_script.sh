#!/bin/bash

# Generate a random name for the memory check script
random_name="memory_check_$(date +%s%N).sh"

# Content of the memory check script
memory_script_content="#!/bin/bash

# Script to check system memory usage
echo \"Memory Usage Information:\"
echo \"=========================\"
free -h
echo \"\"
echo \"Detailed Memory Information:\"
echo \"============================\"
cat /proc/meminfo
echo \"\"
echo \"Memory usage by processes (top 10):\" 
echo \"==================================\"
ps aux --sort=-%mem | head -11"

# Write the content to the randomly named file
echo "$memory_script_content" > "$random_name"

# Make the script executable
chmod +x "$random_name"

echo "Memory check script created with random name: $random_name"
echo "To run it, execute: ./$random_name"