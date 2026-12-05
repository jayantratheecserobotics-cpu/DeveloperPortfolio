#!/bin/bash
# Author: Jayant 

if [ $# -ne 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SRC="${1%/}"
if [ ! -d "$SRC" ]; then
    echo "Error: folder '$SRC' does not exist."
    exit 1
fi

DEST="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$DEST"
TS=$(date +%Y-%m-%d_%H-%M-%S)
FILE="$DEST/backup_$TS.tar.gz"

if tar -czf "$FILE" -C "$(dirname "$SRC")" "$(basename "$SRC")"; then
    SIZE=$(du -h "$FILE" | cut -f1)
    echo "Backup successful: $(basename "$FILE") (Size: $SIZE)"
    echo "$TS - SUCCESS - $FILE ($SIZE)" >> "$DEST/backup.log"
else
    echo "Backup failed."
    echo "$TS - FAILED - $SRC" >> "$DEST/backup.log"
    exit 1
fi
