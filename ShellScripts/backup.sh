#!/bin/bash
# Author: Prayag Bhatia

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"

# Check whether an argument is provided
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <source_folder>"
    exit 1
fi

# Validate source directory
if [ ! -d "$1" ]; then
    echo "Error: Source folder does not exist."
    exit 1
fi

# Create backup destination
mkdir -p "$BACKUP_DIR"

# Generate timestamp and archive name
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
SOURCE_DIR=$(cd "$1" && pwd)
FOLDER_NAME=$(basename "$SOURCE_DIR")
ARCHIVE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

# Create compressed backup
if tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE_DIR")" "$FOLDER_NAME"; then
    SIZE=$(du -h "$ARCHIVE" | cut -f1)

    echo "Backup created successfully!"
    echo "Archive: $ARCHIVE"
    echo "Archive size: $SIZE"

    echo "$TIMESTAMP | SUCCESS | $ARCHIVE | $SIZE" >> "$LOG_FILE"
else
    echo "Backup failed!"
    echo "$TIMESTAMP | FAILED | $SOURCE_DIR" >> "$LOG_FILE"
    rm -f "$ARCHIVE"
    exit 1
fi
