#!/bin/bash
# Author: Piyush Bindal (Roll No: 2601010083)
# Description: Creates a timestamped .tar.gz backup of a folder.
# Usage: ./backup.sh <source-folder>

if [ $# -lt 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

if [ ! -d "$SOURCE" ]; then
    echo "Error: folder '$SOURCE' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="backup_${TIMESTAMP}.tar.gz"

if tar -czf "$BACKUP_DIR/$BACKUP_FILE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    SIZE=$(du -h "$BACKUP_DIR/$BACKUP_FILE" | cut -f1)
    echo "Backup successful!"
    echo "File : $BACKUP_FILE"
    echo "Size : $SIZE"
    echo "$TIMESTAMP | SUCCESS | $BACKUP_FILE | $SIZE" >> "$LOG_FILE"
else
    echo "Backup failed."
    echo "$TIMESTAMP | FAILED | $SOURCE" >> "$LOG_FILE"
    exit 1
fi
