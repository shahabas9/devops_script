#!/bin/bash



###############################################
# Author : Shahabas

# Date : 2026-05-04

# A simple bash script to create a new user and set their password

# set -x : Enable script debugging

# set -e : Exit immediately if a command exits with a non-zero status

# set -o pipefail : The return value of a pipeline is the status of the last command to exit with a non-zero status

############################################

set -e
set -x
set -o pipefail

read -p "Enter the new username you want : " username

sudo adduser -m $username
sudo passwd $username
sudo usermod -aG sudo $username

echo "User created successfully with root privileges" 
