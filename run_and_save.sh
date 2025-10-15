#!/bin/bash

# Generate a random filename
random_filename=$(mktemp --suffix=.txt)

# Run the F# script and save output to the randomly named file
echo "Running F# program and saving output to: $random_filename"
dotnet fsi number_processor.fsx > "$random_filename"

echo "Output saved to: $random_filename"
ls -la "$random_filename"