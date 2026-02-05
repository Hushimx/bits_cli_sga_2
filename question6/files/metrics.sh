#!/bin/bash

FILE="input.txt"

# 1. Check if file exists
if [ ! -f "$FILE" ]; then
    echo "Error: $FILE not found."
    exit 1
fi

# 2. Pre-process the text: 
# - Convert all non-alphanumeric characters to newlines (tr)
# - Remove empty lines (tr -s)
# - Convert to lowercase for consistent unique count
WORDS=$(tr -sc '[:alnum:]' '\n' < "$FILE" | tr '[:upper:]' '[:lower:]')

# 3. Longest and Shortest words
# We use awk to print length and word, sort by length, then take head/tail
LONGEST=$(echo "$WORDS" | awk '{print length, $0}' | sort -rn | head -1 | awk '{print $2}')
SHORTEST=$(echo "$WORDS" | awk '{print length, $0}' | sort -n | head -1 | awk '{print $2}')

# 4. Average word length
# Sum of lengths divided by total count
AVG_LENGTH=$(echo "$WORDS" | awk '{ sum += length; n++ } END { if (n > 0) print sum / n; else print 0 }')

# 5. Total number of unique words
UNIQUE_COUNT=$(echo "$WORDS" | sort | uniq | wc -l)

# Output results
echo "--- Text Metrics for $FILE ---"
echo "Longest word:      $LONGEST"
echo "Shortest word:     $SHORTEST"
echo "Average length:    $AVG_LENGTH"
echo "Unique words:      $UNIQUE_COUNT"
