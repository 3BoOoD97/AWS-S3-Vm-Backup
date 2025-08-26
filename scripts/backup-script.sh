#!/bin/bash

time=$( date +%m-%d-%y_%H_%M_%S )

Backup_file=/home/ubuntu/vm-backups-to-s3/files

Dest=/home/ubuntu/vm-backups-to-s3/backups

filename=file-backup-$time.tar.gz

LOG_FILE="/home/ubuntu/vm-backups-to-s3/logs/backup.log"

S3_BUCKET="abodn70-s3-bash-course-2025"

FILE_TO_UPLOAD="$Dest/$filename"


# Check if AWS CLI is installed
if ! command -v aws &> /dev/null
then
    echo "AWS CLI is not installed!" | tee -a "$LOG_FILE"
    exit 2
fi


# Create backup if file does not exist
if [ -f "$Dest/$filename" ]; then
    echo "Error: file $filename already exists!" | tee -a "$LOG_FILE"
else
    mkdir -p "$Dest"             
    tar -czvf "$Dest/$filename" "$Backup_file"
    echo "Backup Completed. Backup file: $Dest/$filename" | tee -a "$LOG_FILE"

    # Upload backup to S3
    aws s3 cp "$FILE_TO_UPLOAD" "s3://$S3_BUCKET/"
fi


# Print and save the result in LOGFILE
if [ $? -eq 0 ]; then
    echo "File Uploaded to S3 BUCKET: $S3_BUCKET" | tee -a "$LOG_FILE"
else
    echo "Failed to upload the file" | tee -a "$LOG_FILE"
fi




