#!/bin/bash

# Author: Nikhil Pathak

if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE=$1

if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

mkdir -p ~/DeveloperPortfolio_Backups

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

BACKUP_FILE=~/DeveloperPortfolio_Backups/backup_$TIMESTAMP.tar.gz

tar -czf "$BACKUP_FILE" "$SOURCE"

SIZE=$(du -h "$BACKUP_FILE" | cut -f1)

echo "Backup successful!"
echo "File: $BACKUP_FILE"
echo "Size: $SIZE"

echo "$(date) - SUCCESS - $BACKUP_FILE" >> ~/DeveloperPortfolio_Backups/backup.log
