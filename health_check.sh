#!/bin/bash



###############################################
# Author : Shahabas

# Date : 2026-05-07

# A simple bash script to check the status and restart the services on the machine

# set -x : Enable script debugging

# set -e : Exit immediately if a command exits with a non-zero status

# set -o pipefail : The return value of a pipeline is the status of the last command to exit with a non-zero status

############################################


set -x
set -e
set -o pipefail

SERVICE="nginx"

STATUS=$(systemctl is-active $SERVICE)

if [$STATUS != "active"];
then
    echo "the service $SERVICE is not running , starting now"
else
    systemctl restart $SERVICE

# Check again
NEW_STATUS=$(systemctl is-active $SERVICE)

if [ "$NEW_STATUS" = "active" ]; then
    echo "$SERVICE restarted successfully."
else
    echo "Failed to restart $SERVICE. Please check manually."
fi

else
    echo "$SERVICE is running fine."
fi