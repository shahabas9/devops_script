#!/bin/bash



###############################################
# Author : Shahabas

# Date : 2026-05-02

# A simple bash script to count lines, words, and characters in a file

# set -x : Enable script debugging

# set -e : Exit immediately if a command exits with a non-zero status

# set -o pipefail : The return value of a pipeline is the status of the last command to exit with a non-zero status

############################################


set -x
set -e
set -o pipefail

cat ./task_3/arith.sh | wc -lwm 