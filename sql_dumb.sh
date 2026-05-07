#!/bin/bash



###############################################
# Author : Shahabas

# Date : 2026-05-07

# A simple bash script to backup the sql database

# set -x : Enable script debugging

# set -e : Exit immediately if a command exits with a non-zero status

# set -o pipefail : The return value of a pipeline is the status of the last command to exit with a non-zero status

############################################


set -x
set -e
set -o pipefail

DB_NAME="mydatabase"
DB_USER="root"
DB_PASS="password"
BACKUP_DIR="/home/user/db_backups"

DATE=$(date +"%Y-%m-%d_%H-%M-%S")

mkdir -p $BACKUP_DIR

mysqldump -u $DB_USER -p$DB_PASS $DB_NAME > $BACKUP_DIR/${DB_NAME}_$DATE.sql

if [ $? -eq 0 ]; then
echo "Backup successful: ${DB_NAME}_$DATE.sql"
else
echo "Backup failed"
fi
