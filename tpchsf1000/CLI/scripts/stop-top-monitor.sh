#!/bin/bash

PID_FILE=".monitor.pid"

if [ ! -f "$PID_FILE" ]; then
    echo "No active monitoring session found (missing $PID_FILE)."
    exit 1
fi

MONITOR_PID=$(cat "$PID_FILE")

# Check if the process is actually alive before trying to kill it
if kill -0 "$MONITOR_PID" 2>/dev/null; then
    echo "Stopping monitoring loop (PID: $MONITOR_PID)..."
    kill "$MONITOR_PID"
    
    # Clean up the pid file
    rm -f "$PID_FILE"
    echo "Monitoring stopped successfully."
else
    echo "Monitoring process $MONITOR_PID was not running. Cleaning stale PID file."
    rm -f "$PID_FILE"
fi
