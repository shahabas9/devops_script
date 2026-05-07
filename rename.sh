#!/bin/bash



###############################################
# Author : Shahabas

# Date : 2026-05-07

# A simple bash script to rename the files

# set -x : Enable script debugging

# set -e : Exit immediately if a command exits with a non-zero status

# set -o pipefail : The return value of a pipeline is the status of the last command to exit with a non-zero status

############################################


set -x
set -e
set -o pipefail

for file in *.txt; do
    [ -e "$file" ] || continue
    mv -i "$file" "${file%.txt}.bak"
done