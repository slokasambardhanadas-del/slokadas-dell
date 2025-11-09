#!/usr/bin/env bash
# rotate_logs.sh - compress and rotate log files in a directory
# Usage: ./rotate_logs.sh [log_dir] [archive_dir] [days_keep]
LOG_DIR="${1:-/var/log}"
ARCHIVE_DIR="${2:-/tmp/log_archives}"
DAYS_KEEP="${3:-7}"
mkdir -p "$ARCHIVE_DIR"
TIMESTAMP=$(date +'%Y%m%d_%H%M%S')
echo "Archiving logs from $LOG_DIR to $ARCHIVE_DIR/logs_$TIMESTAMP.tar.gz"
tar -czf "$ARCHIVE_DIR/logs_$TIMESTAMP.tar.gz" -C "$LOG_DIR" .
echo "Removing archives older than $DAYS_KEEP days"
find "$ARCHIVE_DIR" -type f -mtime +"$DAYS_KEEP" -print -delete
echo "Logs archived to $ARCHIVE_DIR and old archives removed."
