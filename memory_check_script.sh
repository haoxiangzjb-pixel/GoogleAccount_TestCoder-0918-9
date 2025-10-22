#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Report"
echo "==================="
echo "Date: $(date)"
echo ""
echo "Memory information:"
free -h
echo ""
echo "Memory usage by process:"
ps aux --sort=-%mem | head -10
echo ""
echo "Top memory consuming processes:"
top -b -n1 | grep -E "^%MEM|PID" | head -10