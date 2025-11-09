#!/usr/bin/env bash
# backup.sh - create a compressed backup of a directory (default: /home)
# Usage: ./backup.sh [target_dir] [output_dir]
TARGET_DIR="${1:-/home}"
OUTPUT_DIR="${2:-/tmp/backup}"
TIMESTAMP=$(date +'%Y%m%d_%H%M%S')
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
mkdir -p "$OUTPUT_DIR"
echo "Creating archive of $TARGET_DIR -> $OUTPUT_DIR/$ARCHIVE_NAME"
tar -czf "$OUTPUT_DIR/$ARCHIVE_NAME" -C "$(dirname "$TARGET_DIR")" "$(basename "$TARGET_DIR")"
if [ $? -eq 0 ]; then
  echo "Backup successful: $OUTPUT_DIR/$ARCHIVE_NAME"
else
  echo "Backup failed" >&2
  exit 1
fi
