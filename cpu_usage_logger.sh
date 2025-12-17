#!/bin/bash

LOG_DIR="$HOME/logs"
LOG_FILE="$LOG_DIR/CPU_Usage.txt"

# Create log directory if it does not exist
mkdir -p "$LOG_DIR"

echo "CPU Usage Logger started..."
echo "Logging to $LOG_FILE"
echo "Press CTRL+C to stop."

while true
do
    TIME=$(date "+%Y-%m-%d %H:%M:%S")
    CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
    echo "$TIME - CPU Usage: $CPU%" >> "$LOG_FILE"
    sleep 5
done