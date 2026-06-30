#!/bin/bash

LOG_FILE="../logs/system_log_$(date +%Y%m%d).log"

{
echo "***************************************"
echo "* Welcome, Adam! *"
echo "***************************************"

echo
echo "Current Date and Time:"
date

echo
echo "Disk Usage:"
df -h

echo
echo "Memory Usage:"
free -h

echo
echo "Top 5 Processes by CPU Usage:"
ps -eo pid,user,comm,%cpu,%mem --sort=-%cpu | head -n 6

echo
echo "Output saved to: $LOG_FILE"
} | tee "$LOG_FILE"
