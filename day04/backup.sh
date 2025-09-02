#!/bin/bash

: <<'README'
This is a script for backup with 5 days log rotation.

Usage:
./backup.sh <path to your source> <path to your backup>
README

# Function to display usage
function display_usage() {
    echo "Usage: ./backup.sh <path to your source> <path to your backup>"
}

# Check for argument count
if [ $# -ne 2 ]; then
    display_usage
    exit 1
fi

# Source and backup directories
source_dir="$1"
backup_dir="$2"

# Create timestamp
timestamp=$(date '+%Y-%m-%d_%H-%M-%S')

# Function to create backup
function create_backup() {
    zip -r "${backup_dir}/backup_${timestamp}.zip" "${source_dir}" > /dev/null

    if [ $? -eq 0 ]; then
        echo "Backup created successfully for ${timestamp}"
    else
        echo "Backup failed"
        exit 1
    fi
}

# Function to perform 5-day log rotation
function perform_rotation() {
    backups=($(ls -t "${backup_dir}/backup_"*.zip 2>/dev/null))

    backup_count=${#backups[@]}

    if [ "$backup_count" -gt 5 ]; then
        echo "Performing rotation. Keeping the latest 5 backups..."

        backups_to_remove=("${backups[@]:5}")
        echo "Removing: ${backups_to_remove[@]}"

        for backup in "${backups_to_remove[@]}"; do
            rm -f "$backup"
        done
    fi
}

# Run the functions
create_backup
perform_rotation
