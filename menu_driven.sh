#!/bin/bash



###############################################
# Author : Shahabas

# Date : 2026-05-07

# A simple bash script to menu driven for basic system tasks

# set -x : Enable script debugging

# set -e : Exit immediately if a command exits with a non-zero status

# set -o pipefail : The return value of a pipeline is the status of the last command to exit with a non-zero status

############################################


set -x
set -e
set -o pipefail


while true
do
echo "=============================="
echo " MENU DRIVEN SCRIPT"
echo "=============================="
echo "1. System Information"
echo "2. Create User"
echo "3. Check Disk Usage"
echo "4. Exit"
echo "=============================="

read -p "Enter your choice: " choice

case $choice in

    1)
        echo "---- System Information ----"
        echo "Hostname: $(hostname)"
        echo "OS: $(uname -o)"
        echo "Kernel: $(uname -r)"
        echo "Uptime:"
        uptime
        echo "----------------------------"
        ;;

    2)
        read -p "Enter new username: " username
        sudo useradd $username

        if [ $? -eq 0 ]; then
            echo "User '$username' created successfully."
        else
            echo "Failed to create user."
        fi
        ;;

    3)
        echo "---- Disk Usage ----"
        df -h
        echo "--------------------"
        ;;

    4)
        echo "Exiting..."
        exit 0
        ;;

    *)
        echo "Invalid option. Try again."
        ;;

esac

echo ""
read -p "Press Enter to continue..."
clear

done