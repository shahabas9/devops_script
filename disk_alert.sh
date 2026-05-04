#!/bin/bash



###############################################
# Author : Shahabas

# Date : 2026-05-01

# A simple bash script to monitor disk usage and trigger an alert

# set -x : Enable script debugging

# set -e : Exit immediately if a command exits with a non-zero status

# set -o pipefail : The return value of a pipeline is the status of the last command to exit with a non-zero status

############################################


set -x
set -e
set -o pipefail

disk_usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//g')

threshold=70

if [ $disk_usage -ge $threshold ];
then
  echo "WARNING : Disk space is running low on $(hostname)"
fi
echo "Disk usage is at $disk_usage%"

