#!/bin/bash

# Function to check disk usage
check_disk_usage() {
    # Get the disk usage percentage (removing the % sign)
    usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
    
    echo "Current disk usage: ${usage}%"
    
    # Check if usage is over 80%
    if [ "$usage" -gt 80 ]; then
        echo "ALERT: Disk usage is over 80%!"
        echo "Current usage: ${usage}%"
        
        # Optionally send an email or notification (uncomment if needed)
        # echo "Disk usage is over 80%" | mail -s "Disk Usage Alert" admin@example.com
        
        # Log the alert
        logger "Disk usage alert: ${usage}%"
        
        return 1
    else
        echo "Disk usage is normal: ${usage}%"
        return 0
    fi
}

# Call the function
check_disk_usage