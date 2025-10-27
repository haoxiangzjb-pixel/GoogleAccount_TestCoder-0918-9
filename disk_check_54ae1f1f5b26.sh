#!/bin/bash

# Function to check disk usage
check_disk_usage() {
    # Get the disk usage percentage (removing the % sign)
    usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
    
    echo "Current disk usage: ${usage}%"
    
    # Check if usage is greater than 80%
    if [ "$usage" -gt 80 ]; then
        echo "ALERT: Disk usage is over 80%!"
        echo "Current usage: ${usage}%"
        # You can customize the alert method here (email, log, etc.)
        # For example: echo "Disk usage alert: ${usage}%" | mail -s "Disk Usage Alert" admin@example.com
    else
        echo "Disk usage is within acceptable limits."
    fi
}

# Run the check
check_disk_usage