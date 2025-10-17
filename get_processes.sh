#!/bin/bash

# Script to get list of processes and save to a file with random name

# Generate a random filename
random_name="processes_$(shuf -i 1-99999 -n 1).csv"

# Get the list of processes and save to file
ps aux | awk 'BEGIN {OFS=","} {for(i=1;i<=NF;i++){printf "%s", $i; if(i<NF) printf OFS} printf "\n"}' > "$random_name"

echo "Process list saved to $random_name"