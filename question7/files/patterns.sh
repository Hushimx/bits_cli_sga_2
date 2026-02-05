#!/bin/bash

INPUT="words.txt"

# Check if input file exists
if [ ! -f "$INPUT" ]; then
    echo "Error: $INPUT not found!"
    exit 1
fi

# Clear or create output files
> vowels.txt
> consonants.txt
> mixed.txt

# Process word by word
# We use tr to remove punctuation and put each word on a new line
for word in $(tr -d '[:punct:]' < "$INPUT"); do
    
    # 1. Check for ONLY Vowels (Case Insensitive)
    if [[ "$word" =~ ^[aeiouAEIOU]+$ ]]; then
        echo "$word" >> vowels.txt

    # 2. Check for ONLY Consonants (Case Insensitive)
    # This matches words consisting only of letters that are NOT aeiou
    elif [[ "$word" =~ ^[bcdfghjklmnpqrstvwxyzBCDFGHJKLMNPQRSTVWXYZ]+$ ]]; then
        echo "$word" >> consonants.txt

    # 3. Check for Mixed: Starts with Consonant AND contains both
    # Logic: Starts with consonant, contains at least one vowel, and is not ONLY consonants
    elif [[ "$word" =~ ^[bcdfghjklmnpqrstvwxyzBCDFGHJKLMNPQRSTVWXYZ] ]]; then
        # Check if it contains at least one vowel to qualify as "mixed"
        if [[ "$word" =~ [aeiouAEIOU] ]]; then
            echo "$word" >> mixed.txt
        fi
    fi
done

echo "Processing complete. Check vowels.txt, consonants.txt, and mixed.txt."
