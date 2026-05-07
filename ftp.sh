#!/bin/bash



###############################################
# Author : Shahabas

# Date : 2026-05-07

# A simple bash script to upload file to FTP server

# set -x : Enable script debugging

# set -e : Exit immediately if a command exits with a non-zero status

# set -o pipefail : The return value of a pipeline is the status of the last command to exit with a non-zero status

############################################




FILE="/path/to/file.txt"
FTP_SERVER="ftp://yourserver.com"
USERNAME="youruser"
PASSWORD="yourpass"

echo "Uploading file..."

curl -T "$FILE" -u "$USERNAME:$PASSWORD" "$FTP_SERVER/$(basename $FILE)"

if [ $? -eq 0 ]; then
echo "Upload successful"
else
echo "Upload failed"
fi
