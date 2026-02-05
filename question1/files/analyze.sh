#!/bin/bash

# Check if exactly one argument is provided
if [ "$#" -ne 1 ]; then
    echo "Error: Please provide exactly one argument (file or directory path)."
    exit 1
fi

PATH_ARG=$1

# Check if the path exists
if [ ! -e "$PATH_ARG" ]; then
    echo "Error: The path '$PATH_ARG' does not exist."
    exit 1
fi

# Logic for a regular file
if [ -f "$PATH_ARG" ]; then
    echo "File Analysis: $PATH_ARG "
    LINES=$(wc -l < "$PATH_ARG")
    WORDS=$(wc -w < "$PATH_ARG")
    CHARS=$(wc -c < "$PATH_ARG")
    
    echo "Lines: $LINES"
    echo "Words: $WORDS"
    echo "Characters: $CHARS"

# Logic for a directory
elif [ -d "$PATH_ARG" ]; then
    echo "Directory Analysis: $PATH_ARG"
    # Counts only files in the current directory (non-recursive)
    TOTAL_FILES=$(find "$PATH_ARG" -maxdepth 1 -type f | wc -l)
    TXT_FILES=$(find "$PATH_ARG" -maxdepth 1 -type f -name "*.txt" | wc -l)
    
    echo "Total files: $TOTAL_FILES"
    echo "Number of .txt files: $TXT_FILES"

else
    echo "Error: Path exists but is neither a regular file nor a directory."
fi
