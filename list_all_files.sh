#!/bin/bash



###############################################
# Author : Shahabas

# Date : 2026-05-02

# A simple bash script to list all files and directories

# set -x : Enable script debugging

# set -e : Exit immediately if a command exits with a non-zero status

# set -o pipefail : The return value of a pipeline is the status of the last command to exit with a non-zero status

############################################


set -x
set -e
set -o pipefail

echo "List All Files and Directories"

ls -lh | awk '{print $9 }'