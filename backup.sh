#!/bin/bash

set -e

trap 'echo "ERROR: Script failed on line $LINENO"' ERR

APP_DIR="$HOME/lms/app"
BACKUP_DIR="$HOME/lms/backups"
DEPLOY_DIR="$HOME/lms/deploy"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

log()
{
echo "[$(date +"%Y-%m-%d %H:%M:%S")] $1"
}

log "=== BACKUP & DEPLOY STARTED ==="

log "Creating backup of $APP_DIR"

tar -czf "$BACKUP_FILE" -C "$HOME/lms" app

log "Backup created: $BACKUP_FILE"

log "Deploying to $DEPLOY_DIR"

rm -rf "$DEPLOY_DIR"/*

tar -xzf "$BACKUP_FILE" -C "$DEPLOY_DIR"

log "Deploy complete"

log "Cleaning up old backups, keeping last 5"

ls -t "$BACKUP_DIR"/backup_*.tar.gz | tail -n +6 | xargs -r rm -f

log "Cleanup complete"

log "===== SUMMARY ====="

FILE_COUNT=$(find "$APP_DIR" -type f | wc -l)

BACKUP_SIZE=$(du -sh "$BACKUP_FILE" | cut -f1)

log "Files backed up: $FILE_COUNT"
log "Backup size: $BACKUP_SIZE"
log "Backup location: $BACKUP_FILE"
log "Deploy location: $DEPLOY_DIR"
log "Total backups stored: $(ls $BACKUP_DIR/backup_*.tar.gz 2>/dev/null | wc -l)"
log "===== DONE ====="
