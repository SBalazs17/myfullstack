#!/bin/bash

set -e

cd "$(dirname "$0")/.."

BACKUP_DIR="./backups"

mkdir -p "$BACKUP_DIR"

DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/mysql_$DATE.sql"

echo "MySQL backup készítése..."

docker compose exec -T mysql \
    mysqldump \
    -uapp \
    -psecret \
    app > "$BACKUP_FILE"

echo "Backup elkészült:"
echo "$BACKUP_FILE"