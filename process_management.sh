#!/bin/bash



###############################################
# Author : Shahabas

# Date : 2026-05-07

# A simple bash script to kill a high consuming process
# set -x : Enable script debugging

# set -e : Exit immediately if a command exits with a non-zero status

# set -o pipefail : The return value of a pipeline is the status of the last command to exit with a non-zero status

############################################

echo "Top Memory Consuming Processes:"
echo "--------------------------------"

# Show top 10 memory consuming processes

ps -eo pid,comm,%mem --sort=-%mem | head -n 11

echo "--------------------------------"
read -p "Enter PID to kill (or press Enter to skip): " pid

# Check if input is empty

if [ -z "$pid" ]; then
echo "No process selected. Exiting."
exit 0
fi

# Check if PID exists

if ps -p $pid > /dev/null 2>&1; then
read -p "Are you sure you want to kill process $pid? (y/n): " confirm

if [ "$confirm" = "y" ]; then
    kill $pid

    if [ $? -eq 0 ]; then
        echo "Process $pid killed successfully."
    else
        echo "Failed to kill process $pid."
    fi
else
    echo "Operation cancelled."
fi

else
echo "Invalid PID."
fi