#!/bin/bash



###############################################
# Author : Shahabas

# Date : 2026-05-07

# A simple bash script to backup the postgresql database

# set -x : Enable script debugging

# set -e : Exit immediately if a command exits with a non-zero status

# set -o pipefail : The return value of a pipeline is the status of the last command to exit with a non-zero status

############################################


set -x
set -e
set -o pipefail


DB_NAME="mydatabase"
DB_USER="postgres"
BACKUP_DIR="/home/user/db_backups"

DATE=$(date +"%Y-%m-%d_%H-%M-%S")

mkdir -p $BACKUP_DIR

PGPASSWORD="yourpassword" pg_dump -U $DB_USER $DB_NAME > $BACKUP_DIR/${DB_NAME}_$DATE.sql

if [ $? -eq 0 ]; then
echo "Backup successful: ${DB_NAME}_$DATE.sql"
else
echo "Backup failed"
fi