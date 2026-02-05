#!/bin/bash


if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <dirA> <dirB>"
    exit 1
fi

DIR1=$1
DIR2=$2


if [[ ! -d "$DIR1" || ! -d "$DIR2" ]]; then
    echo "Error: Both arguments must be valid directories."
    exit 1
fi


files_A=$(ls "$DIR1" | sort)
files_B=$(ls "$DIR2" | sort)

echo "--- Files present only in $DIR1 ---"
comm -23 <(echo "$files_A") <(echo "$files_B")

echo -e "\n--- Files present only in $DIR2 ---"
comm -13 <(echo "$files_A") <(echo "$files_B")

echo -e "\n--- Content Comparison for Common Files ---"
common_files=$(comm -12 <(echo "$files_A") <(echo "$files_B"))

if [ -z "$common_files" ]; then
    echo "No common files found."
else
    for file in $common_files; do
        if cmp -s "$DIR1/$file" "$DIR2/$file"; then
            echo "[MATCH]  $file: Contents are identical."
        else
            echo "[MISMATCH] $file: Contents differ."
        fi
    done
fi
