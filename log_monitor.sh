#!/bin/bash



###############################################
# Author : Shahabas

# Date : 2026-05-02

# A simple bash script to monitor a log file for a specific keyword

# set -x : Enable script debugging

# set -e : Exit immediately if a command exits with a non-zero status

# set -o pipefail : The return value of a pipeline is the status of the last command to exit with a non-zero status

############################################


set -x
set -e
set -o pipefail

LOGFILE="/var/log/system.log"
KEYWORD="ERROR"

tail -Fn0 "$LOGFILE" | while read line; do
    echo "$line" | grep -q "$KEYWORD"
    if [ $? -eq 0 ]; then
        osascript -e "display notification \"Keyword detected: $KEYWORD\" with title \"Log Alert\""
    fi
done