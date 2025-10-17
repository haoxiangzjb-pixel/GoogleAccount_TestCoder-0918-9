#!/bin/bash

# Create a random filename with .sh extension
random_filename="memory_check_$(date +%s%N).sh"

# Copy the memory check script to the random filename
cat > "/workspace/$random_filename" << 'EOF'
#!/bin/bash

# Function to check memory usage
check_memory_usage() {
    echo "Memory Usage Report - $(date)"
    echo "=================================="
    
    # Display memory information using free command
    free -h
    
    echo ""
    echo "Detailed Memory Information:"
    echo "------------------------------"
    
    # Display more detailed memory information
    cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached|SwapTotal|SwapFree"
    
    echo ""
    echo "Top 10 Memory-Consuming Processes:"
    echo "----------------------------------"
    
    # Display top 10 processes by memory usage
    ps aux --sort=-%mem | head -11
}

# Call the function to check memory usage
check_memory_usage
EOF

# Make the random file executable
chmod +x "/workspace/$random_filename"

echo "Memory check script saved to: /workspace/$random_filename"