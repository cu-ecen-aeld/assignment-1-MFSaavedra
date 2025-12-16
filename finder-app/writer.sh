#!/bin/bash

if [ ! $# -eq 2 ]; then
    echo "Error: Incorrect arguments provided"
    echo "Usage: $0 <file_path> <text_string>"
    exit 1
fi

writefile=$1
writestr=$2

# Extract the directory path from the file path
dirpath=$(dirname "$writefile")

# Create the directory path if it doesn't exist
mkdir -p "$dirpath"

# Check if directory creation was successful
if [ $? -ne 0 ]; then
    echo "Error: Could not create directory path $dirpath"
    exit 1
fi

echo "$writestr" > "$writefile"

# Check if file creation was successful
if [ $? -ne 0 ]; then
    echo "Error: Could not create file $writefile"
    exit 1
fi
