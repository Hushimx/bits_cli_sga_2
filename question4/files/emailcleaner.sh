#!/bin/bash

INPUT="emails.txt"


if [ ! -f "$INPUT" ]; then
    echo "Error: $INPUT not found!"
    exit 1
fi


REGEX="^[a-zA-Z0-9]+@[a-zA-Z]+\.com$"


grep -E "$REGEX" "$INPUT" | sort | uniq > valid.txt


grep -vE "$REGEX" "$INPUT" > invalid.txt

echo "Cleaning complete."
echo "Valid emails saved to valid.txt (Duplicates removed)."
echo "Invalid emails saved to invalid.txt."
