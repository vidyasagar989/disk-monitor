#!/bin/bash
# ===========================================
# Disk Monitor Script
# Author: Vidyasagar D
# Description: Monitors disk usage across
#              multiple mount points
# ===========================================

# --- Configuration (change these as needed) ---
WARNING_THRESHOLD=70
CRITICAL_THRESHOLD=90
LOG_FILE="/tmp/disk-monitor.log"
MOUNT_POINTS=("/" "/tmp")
log_message() {
	local LEVEL=$1
	local MESSAGE=$2
	local TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
	echo "[$TIMESTAMP] [$LEVEL] $MESSAGE" | tee -a "$LOG_FILE"
}
check_disk() {
	local MOUNT=$1
	local USAGE=$(df "$MOUNT" | awk 'NR==2 {print $5}' | sed 's/%//')
	local USED=$(df -h "$MOUNT" | awk 'NR==2 {print $3}')
	local AVAIL=$(df -h "$MOUNT" | awk 'NR==2 {print $4}')
	local SIZE=$(df -h "$MOUNT" | awk 'NR==2 {print $2}')

	if [ "$USAGE" -ge "$CRITICAL_THRESHOLD" ]; then
		log_message "CRITICAL" "Mount=$MOUNT Size=$SIZE Used=$USED Avail=$AVAIL Usage=$USAGE%"
	elif [ "$USAGE" -ge "$WARNING_THRESHOLD" ]; then
                log_message "WARNING" "Mount=$MOUNT Size=$SIZE Used=$USED Avail=$AVAIL Usage=$USAGE%"
	else
		log_message "INFO" "Mount=$MOUNT Size=$SIZE Used=$USED Avail=$AVAIL Usage=$USAGE%"
	fi
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
	log_message "INFO" "Disk Monitor Started."
	for MOUNT in "${MOUNT_POINTS[@]}"; do
		check_disk "$MOUNT"
	done
	log_message "INFO" "Disk Monitor Completed."
fi
