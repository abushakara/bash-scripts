#!/bin/bash

#stop when error and show line+command for easier debugging
set -eE
trap 'echo "Error on line $LINENO: command: [$BASH_COMMAND]" ' ERR

SOURCE_DIR="$HOME/test_logs"
ARCHIVE_DIR="$HOME/log_archive"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

#create the report if not already made

touch /home/samer/cleanup_report.txt

REPORT="$HOME/cleanup_report.txt"

echo "===== Log Cleanup Report =====" > "$REPORT"

echo "Date: $TIMESTAMP" >> "$REPORT"

#check if the source log folder exists.

if [ -d "$SOURCE_DIR" ]; then
echo "Source folder: $SOURCE_DIR" >> "$REPORT"
else
echo "Source folder does not exist" >> "$REPORT"
exit 1
fi

#check if the archive folder exists.

if [ -d "$ARCHIVE_DIR" ]; then
echo "Archive folder: $ARCHIVE_DIR" >> "$REPORT"
else
mkdir "$ARCHIVE_DIR"
echo "Created the log_archive folder" >> "$REPORT"
fi

#Find all .log files older than 7 days in the source folder.

OLD_FILES=$(find "$SOURCE_DIR" -name "*.log" -type f -mtime +7)

NO_ARCHIVED_F=$(echo "$OLD_FILES" | grep -c "." || true)

echo "Files Archived: $NO_ARCHIVED_F" >> "$REPORT"

if [ -n "$OLD_FILES" ]; then
tar -czf "$ARCHIVE_DIR/logs_$TIMESTAMP.tar.gz" $OLD_FILES
fi

#Delete any archived files older than 30 days from the archive folder.

VOLD_FILES=$(find "$ARCHIVE_DIR" -type f -mtime +30)

NO_DELETED_F=$(echo "$VOLD_FILES" | grep -c "." || true)
echo "Old Archives Deleted: $NO_DELETED_F" >> "$REPORT"

if [ -n "$VOLD_FILES" ]; then
rm -f $VOLD_FILES
fi

echo "Status: SUCCESS" >> "$REPORT"
echo "==============================" >> "$REPORT"
