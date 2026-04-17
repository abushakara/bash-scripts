# Bash Scripts — Linux & Automation

Scripts written during the Shell Scripting module of my DevOps with AWS training at PSUT.

## Scripts

### log_cleanup.sh
Automates log file maintenance for a server.

- Finds all `.log` files older than 7 days and compresses them into a timestamped archive
- Deletes archives older than 30 days to free up disk space
- Generates a cleanup report with file counts and status

### backup.sh
Automates application backup and deployment.

- Creates a timestamped compressed backup of an app directory
- Deploys the backup to a separate deploy directory
- Keeps only the last 5 backups, automatically removing older ones
- Logs every step with timestamps and prints a summary on completion

## Concepts Demonstrated

- Bash error handling with `set -e` and `trap`
- File searching with `find` and `-mtime`
- Archiving and compression with `tar`
- Automated cleanup with `ls`, `tail`, and `xargs`
- Logging functions and report generation

## Course

DevOps with AWS — PSUT Training Center
