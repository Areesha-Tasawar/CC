#!/bin/bash

BACKENDS=("10.0.10.156" "10.0.10.68" "10.0.10.187")
LOG_FILE="/var/log/backend_health.log"
INTERVAL=30

echo "[$(date '+%Y-%m-%d %H:%M:%S')] Starting backend health monitor..." | sudo tee -a "$LOG_FILE"

while true; do
  for ip in "${BACKENDS[@]}"; do
    STATUS=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "http://${ip}/")
    TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
    if [ "$STATUS" -eq 200 ]; then
      echo "[$TIMESTAMP] OK: Backend $ip returned HTTP $STATUS" | sudo tee -a "$LOG_FILE"
    else
      echo "[$TIMESTAMP] ALERT: Backend $ip FAILED (HTTP $STATUS)" | sudo tee -a "$LOG_FILE"
    fi
  done
  sleep "$INTERVAL"
done
