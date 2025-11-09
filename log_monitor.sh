#!/usr/bin/env bash
# log_monitor.sh - tail a logfile and alert on keywords
# Usage: ./log_monitor.sh [logfile] [keywords CSV] [alert_log]
LOGFILE="${1:-/var/log/syslog}"
KEYWORDS="${2:-ERROR,CRITICAL,FAIL}"
ALERT_LOG="${3:-/tmp/log_alerts.log}"
echo "Monitoring $LOGFILE for keywords: $KEYWORDS"
IFS=',' read -ra KEYS <<< "$KEYWORDS"
tail -n0 -F "$LOGFILE" 2>/dev/null | while read LINE; do
  for K in "${KEYS[@]}"; do
    if echo "$LINE" | grep -q "$K"; then
      echo "$(date +'%Y-%m-%d %H:%M:%S') ALERT: $LINE" | tee -a "$ALERT_LOG"
    fi
  done
done
