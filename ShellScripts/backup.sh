#!/usr/bin/env bash
# Author: Aarna Vashist (2601730401)
# Description: Creates a compressed backup archive of a target folder and logs the result.

# Check that an argument is provided
if [ "$#" -lt 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_DIR="$1"
TIMESTAMP=$(date "+%Y-%m-%d_%H-%M-%S")
LOG_TIME=$(date "+%Y-%m-%d %H:%M:%S")
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"

mkdir -p "$BACKUP_DIR"

# Check that the provided folder exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Folder '$SOURCE_DIR' does not exist."
    echo "[$LOG_TIME] FAILED - Folder not found: $SOURCE_DIR" >> "$LOG_FILE"
    exit 1
fi

ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$BACKUP_DIR/$ARCHIVE_NAME"

# Create compressed backup archive
if tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"; then
    ARCHIVE_SIZE=$(du -h "$ARCHIVE_PATH" 2>/dev/null | awk '{print $1}')
    [ -z "$ARCHIVE_SIZE" ] && ARCHIVE_SIZE=$(wc -c < "$ARCHIVE_PATH")" bytes"
    echo "Backup created successfully: $ARCHIVE_NAME (Size: $ARCHIVE_SIZE)"
    echo "[$LOG_TIME] SUCCESS - Created $ARCHIVE_NAME (Size: $ARCHIVE_SIZE) from $SOURCE_DIR" >> "$LOG_FILE"
else
    echo "Error: Failed to create backup archive for '$SOURCE_DIR'."
    echo "[$LOG_TIME] FAILED - Archive creation failed for $SOURCE_DIR" >> "$LOG_FILE"
    exit 1
fi
