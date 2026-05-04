#!/bin/bash



###############################################
# Author : Shahabas

# Date : 2026-05-01

# A simple bash script to check if a service is running and restart it if stopped

# set -x : Enable script debugging

# set -e : Exit immediately if a command exits with a non-zero status

# set -o pipefail : The return value of a pipeline is the status of the last command to exit with a non-zero status

############################################


set -x
set -e
set -o pipefail

SERVICE="nginx"

if systemctl is-active --quiet $SERVICE; then
    echo "$(date) - $SERVICE is running"
else
    echo "$(date) - $SERVICE is NOT running. Restarting..."
    sudo systemctl restart $SERVICE
fi