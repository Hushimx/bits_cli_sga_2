#!/bin/bash


if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <directory_path>"
    exit 1
fi

TARGET_DIR=$1


if [ ! -d "$TARGET_DIR" ]; then
    echo "Error: Directory '$TARGET_DIR' does not exist."
    exit 1
fi


BACKUP_DIR="$TARGET_DIR/backup"
mkdir -p "$BACKUP_DIR"

echo "Starting background move operations from $TARGET_DIR to $BACKUP_DIR..."
echo "Parent Script PID: $$"


for file in "$TARGET_DIR"/*; do

    if [ -f "$file" ]; then
        filename=$(basename "$file")
        

        mv "$file" "$BACKUP_DIR/" &
        

        bg_pid=$!
        echo "Moving $filename [PID: $bg_pid]"
    fi
done


echo "Waiting for all background tasks to finish..."
wait

echo "All files moved successfully to $BACKUP_DIR."
