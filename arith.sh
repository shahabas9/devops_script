#!/bin/bash



###############################################
# Author : fiza

# Date : 2026-05-01

# A simple bash script to perform basic arithmetic operations

# set -x : Enable script debugging

# set -e : Exit immediately if a command exits with a non-zero status

# set -o pipefail : The return value of a pipeline is the status of the last command to exit with a non-zero status

############################################


set -x
set -e
set -o pipefail

read -p "enter the first number : " num1
read -p "enter the second number : " num2

add=$(( num1 + num2 ))
sub=$(( num1 - num2 ))
mul=$(( num1 * num2 ))
div=$(( num1 / num2 ))

echo "addition : $add"
echo "subtraction : $sub"
echo "multiplication : $mul"
echo "division : $div"