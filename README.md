# VM Backups to AWS S3 (Bash + Cron)

This project demonstrates how to **automate backups of files from a Linux VM and replicate them to an AWS S3 bucket** using:
- A **Bash script** for compression and upload.
- A **cron job** for scheduling.
- An **S3 bucket** in AWS as the storage target.

---

## Project Structure

```
vm-backups-to-s3/
├── scripts/
│   └── backup-script.sh        # Main Bash script
├── config/
│   └── cron.example            # Example cron configuration
├── files/                      # Source files to back up
├── backups/                    # Local backups (before upload)
├── logs/
│   └── backup.log              # Execution & upload log
└── README.md
```

---

## Prerequisites

1. **Linux VM** with Bash.
2. **AWS CLI** installed:
   ```bash
   curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
   unzip awscliv2.zip
   sudo ./aws/install
   ```
3. Configure AWS CLI:
   ```bash
   aws configure
   ```
   Provide your **AWS Access Key ID**, **Secret Key**, and **Region**.

4. **S3 bucket** created (e.g., `abodn70-s3-bash-course-2025`) with proper permissions.

---

## Bash Script

The script (`scripts/backup-script.sh`) will:

1. Check if **AWS CLI** is installed (exit if not).
2. Compress the `files/` directory into a `.tar.gz` file under `backups/`.
3. Log backup status into `logs/backup.log`.
4. Upload the archive to the configured S3 bucket.
5. Log upload result (success or failure).

---

## Scheduling with Cron

Example cron job (`config/cron.example`):

```cron
*/2 * * * * root /home/ubuntu/vm-backups-to-s3/scripts/backup-script.sh >> /home/ubuntu/vm-backups-to-s3/logs/cron.log 2>&1
```

- Runs the script every **2 minutes**.
- Redirects stdout/stderr to `logs/cron.log`.

---

## Logging

The script appends messages to `logs/backup.log` in these cases:

- `AWS CLI is not installed!`
- `Error: file <name>.tar.gz already exists!`
- `Backup Completed. Backup file: backups/<name>.tar.gz`
- `Backup FAILED while creating archive`
- `File Uploaded to S3 BUCKET: <bucket-name>`
- `Failed to upload the file`

---

## Architecture Diagram



<img width="2618" height="1706" alt="AWS-S3-Vm-Backup-Diagram" src="https://github.com/user-attachments/assets/842c3761-d6a0-46aa-a96d-334169a6c262" />

---

## Usage

1. Clone the repo:
   ```bash
   git clone git@github.com:<USERNAME>/vm-backups-to-s3.git
   cd vm-backups-to-s3
   ```

2. Make the script executable:
   ```bash
   chmod +x scripts/backup-script.sh
   ```

3. Run manually:
   ```bash
   ./scripts/backup-script.sh
   ```

4. Verify:
   - Backup archive created under `backups/`
   - Logs written under `logs/backup.log`
   - File uploaded to your S3 bucket.

---

## Example Log Output

```text
Backup Completed. Backup file: backups/file-backup-08-26-25_14_30_00.tar.gz
File Uploaded to S3 BUCKET: abodn70-s3-bash-course-2025
```

If something goes wrong:

```text
AWS CLI is not installed!
Error: file file-backup-08-26-25_14_30_00.tar.gz already exists!
Failed to upload the file
```

---

