#!/bin/bash
# Author: Yash Verma | Roll No: 2601010064 | Capstone Q2 Script 2B

if [ "$#" -lt 1 ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SOURCE_DIR="$1"
if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Source folder '$SOURCE_DIR' does not exist."
  exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$BACKUP_DIR/$ARCHIVE_NAME"

tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"
if [ $? -eq 0 ]; then
  SIZE=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')
  echo "Backup created successfully: $ARCHIVE_NAME (Size: $SIZE)"
  echo "[$(date +"%Y-%m-%d %H:%M:%S")] SUCCESS: Created $ARCHIVE_NAME ($SIZE) from $SOURCE_DIR" >> "$BACKUP_DIR/backup.log"
else
  echo "Error: Backup failed for '$SOURCE_DIR'."
  echo "[$(date +"%Y-%m-%d %H:%M:%S")] FAILED: Could not back up $SOURCE_DIR" >> "$BACKUP_DIR/backup.log"
  exit 1
fi
