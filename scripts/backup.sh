#!/bin/bash

SOURCE_DIR="/var/www/html"
BACKUP_DIR="$HOME/Backup"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="website-backup-$TIMESTAMP.tar.gz"

echo "=========================================="
echo "          WEBSITE BACKUP SCRIPT           "
echo "=========================================="

# Create dedicated Backup folder if it doesn't exist
mkdir -p "$BACKUP_DIR"

echo "Backing up $SOURCE_DIR..."
sudo tar -czf "$BACKUP_DIR/$BACKUP_FILE" -C "$SOURCE_DIR" .

if [ $? -eq 0 ]; then
    echo "[SUCCESS] Backup created successfully!"
    echo "Location : $BACKUP_DIR/$BACKUP_FILE"
    echo "Size     : $(du -h "$BACKUP_DIR/$BACKUP_FILE" | cut -f1)"
else
    echo "[ERROR] Website backup failed."
fi

echo "=========================================="
#!/bin/bash

SOURCE_DIR="/var/www/html"
BACKUP_DIR="$HOME/Backup"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="website-backup-$TIMESTAMP.tar.gz"

echo "=========================================="
echo "          WEBSITE BACKUP SCRIPT           "
echo "=========================================="

# Create dedicated Backup folder if it doesn't exist
mkdir -p "$BACKUP_DIR"

echo "Backing up $SOURCE_DIR..."
sudo tar -czf "$BACKUP_DIR/$BACKUP_FILE" -C "$SOURCE_DIR" .

if [ $? -eq 0 ]; then
    echo "[SUCCESS] Backup created successfully!"
    echo "Location : $BACKUP_DIR/$BACKUP_FILE"
    echo "Size     : $(du -h "$BACKUP_DIR/$BACKUP_FILE" | cut -f1)"
else
    echo "[ERROR] Website backup failed."
fi

echo "=========================================="
