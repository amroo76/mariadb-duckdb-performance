#!/bin/bash

LOG_FILE="top-monitor_$(date +%d-%m-%y-%H_%M).log"
PID_FILE=".monitor.pid"

# Check if it's already running to avoid duplicate loops
if [ -f "$PID_FILE" ] && kill -0 $(cat "$PID_FILE") 2>/dev/null; then
    echo "Monitoring is already running (PID: $(cat "$PID_FILE"))."
    exit 1
fi

echo "Starting CPU monitoring every 10 seconds..."

# Launch the loop explicitly as a background process string
nohup bash -c '
while true; do
  echo "=== TIMESTAMP: $(date "+%Y-%m-%d %H:%M:%S") ===" >> '"$LOG_FILE"'
  top -b -n 1 -o +%CPU | head -n 17 >> '"$LOG_FILE"'
  echo -e "\n" >> '"$LOG_FILE"'
  sleep 10
done' > /dev/null 2>&1 &

# Save the background process ID of the loop
echo $! > "$PID_FILE"
echo "Monitoring started. Logging to $LOG_FILE. (PID: $!)"
