#!/bin/bash



###############################################
# Author : Shahabas

# Date : 2026-05-02

# A simple bash script to check if the file exists

# set -x : Enable script debugging

# set -e : Exit immediately if a command exits with a non-zero status

# set -o pipefail : The return value of a pipeline is the status of the last command to exit with a non-zero status

############################################


set -x
set -e
set -o pipefail


read -p "Enter your file name : " filename

read -p "Enter the word to be replaced : " oldword

read -p "Enter the new word : " newword

sed -i '' "s/$oldword/$newword/g" $filename

echo "Word replaced successfully" 