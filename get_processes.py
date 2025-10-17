#!/usr/bin/env python3

import psutil
import csv
import random
import os

# Generate a random filename
random_name = f"processes_{random.randint(1, 99999)}.csv"

# Get the list of processes
processes = []
for proc in psutil.process_iter(['pid', 'name', 'username', 'cpu_percent', 'memory_percent', 'status']):
    try:
        processes.append(proc.info)
    except (psutil.NoSuchProcess, psutil.AccessDenied):
        # Handle cases where process disappears or access is denied
        pass

# Write the process information to a CSV file
with open(random_name, 'w', newline='', encoding='utf-8') as csvfile:
    fieldnames = ['pid', 'name', 'username', 'cpu_percent', 'memory_percent', 'status']
    writer = csv.DictWriter(csvfile, fieldnames=fieldnames)
    
    writer.writeheader()
    for proc in processes:
        writer.writerow(proc)

print(f"Process list saved to {random_name}")