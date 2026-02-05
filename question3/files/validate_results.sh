#!/bin/bash


INPUT_FILE="marks.txt"


if [ ! -f "$INPUT_FILE" ]; then
    echo "Error: $INPUT_FILE not found."
    exit 1
fi


FAILED_ONE_TOTAL=0
PASSED_ALL_TOTAL=0


FAILED_ONE_LIST=""
PASSED_ALL_LIST=""


while IFS=',' read -r roll name m1 m2 m3 || [ -n "$roll" ]; do

    [ -z "$roll" ] && continue

    fail_count=0


    [ "$m1" -lt 33 ] && ((fail_count++))
    [ "$m2" -lt 33 ] && ((fail_count++))
    [ "$m3" -lt 33 ] && ((fail_count++))


    if [ "$fail_count" -eq 1 ]; then
        FAILED_ONE_LIST+="$name (Roll: $roll)\n"
        ((FAILED_ONE_TOTAL++))
    elif [ "$fail_count" -eq 0 ]; then
        PASSED_ALL_LIST+="$name (Roll: $roll)\n"
        ((PASSED_ALL_TOTAL++))
    fi

done < "$INPUT_FILE"


echo "--- Students who failed in exactly ONE subject ---"
echo -e "${FAILED_ONE_LIST:-None}"
echo ""

echo "--- Students who passed in ALL subjects ---"
echo -e "${PASSED_ALL_LIST:-None}"
echo ""

echo "--- Summary Count ---"
echo "Students failed in exactly one subject: $FAILED_ONE_TOTAL"
echo "Students passed in all subjects: $PASSED_ALL_TOTAL"
