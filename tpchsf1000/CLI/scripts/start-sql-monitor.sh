#!/bin/bash
filename="memory_$(date +%d-%m-%y-%H_%M).log"
interval=10

echo "Starting memory logger background job..."

# The loop wrapped in parentheses running in the background
(
while true
do
    echo "$(date)" >> "$filename"
    duckdb /var/lib/mysql/tpch.db -storage-version latest -c 'FROM duckdb_memory()'  >> "$filename"
    sleep $interval
done
) &

# Save the PID of the background process we just started
echo $! > pid.file
echo "Script started with PID $(cat pid.file). PID saved to pid.file."
