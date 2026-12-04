
#!/bin/bash

# Name: Shaurya Sundriyal
# Roll Number: YOUR_ROLL_NUMBER
# Date: 04-12-2026

# Check whether source folder is provided
if [ -z "$1" ]; then
    echo "Error: Please provide a source folder."
    exit 1
fi

SOURCE="$1"

# Check whether source folder exists
if [ ! -d "$SOURCE" ]; then
    echo "Error: Source folder does not exist."
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate backup filename
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

# Create compressed backup
tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"

# Display backup details
echo "Backup created successfully!"
echo "Filename: $BACKUP_FILE"

SIZE=$(du -h "$BACKUP_FILE" | cut -f1)
echo "Backup size: $SIZE"

# Add backup details to log
echo "$(date): $BACKUP_FILE | Size: $SIZE" >> "$BACKUP_DIR/backup.log"
