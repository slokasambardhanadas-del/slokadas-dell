#!/usr/bin/env bash
# menu.sh - simple menu to run maintenance scripts
BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
PS3="Select an option: "
options=("Backup" "Update & Cleanup" "Monitor Logs" "Rotate Logs" "Exit")
select opt in "${options[@]}"; do
  case $REPLY in
    1) $BASE_DIR/backup.sh ;;
    2) sudo $BASE_DIR/update_cleanup.sh ;;
    3) $BASE_DIR/log_monitor.sh ;;
    4) $BASE_DIR/rotate_logs.sh ;;
    5) echo "Goodbye!"; break ;;
    *) echo "Invalid option";;
  esac
done
