#!/bin/bash

if [ ! $# -eq 2 ]; then
    echo "Error: Incorrect arguments provided"
    echo "Usage: $0 <directory_path> <search_string>"
    exit 1
fi

filesdir=$1
searchstr=$2

# Check if filesdir is a directory
if [ ! -d "$filesdir" ]; then
    echo "Error: $filesdir is not a directory on the filesystem"
    exit 1
fi

# Count the number of files (not directories) recursively
num_files=$(find "$filesdir" -type f | wc -l)

num_matches=$(grep -r "$searchstr" "$filesdir" 2>/dev/null | wc -l)

echo "The number of files are $num_files and the number of matching lines are $num_matches"
