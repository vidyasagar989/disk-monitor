# Disk Monitor

A production-grade disk monitoring script written in Bash.
Monitors multiple mount points, logs results with timestamps,
and triggers alerts based on configurable thresholds.

## Features

- Monitors multiple mount points simultaneously
- Three severity levels: INFO, WARNING, CRITICAL
- Timestamped structured logging to file
- Human readable disk sizes
- Configurable thresholds in one place
- Safe to source from other scripts
- Schedulable via cron

## How It Works

The script checks disk usage on each configured mount point.
If usage exceeds the WARNING threshold it logs a WARNING.
If usage exceeds the CRITICAL threshold it logs a CRITICAL alert.
All results are written to screen and to a log file simultaneously.

## Configuration

Edit these values at the top of the script:

| Variable            | Default | Description                    |
|---------------------|---------|--------------------------------|
| WARNING_THRESHOLD   | 70      | Percentage to trigger WARNING  |
| CRITICAL_THRESHOLD  | 90      | Percentage to trigger CRITICAL |
| LOG_FILE            | /tmp/disk-monitor.log | Log file path      |
| MOUNT_POINTS        | / /tmp  | Mount points to monitor        |

## Usage

Run directly:

    bash shelldisk.sh

Source into another script:

    source shelldisk.sh
    check_disk "/data"

Schedule with cron every 5 minutes:

    */5 * * * * /bin/bash /path/to/shelldisk.sh

## Sample Output

    [2026-04-29 01:17:01] [INFO] Disk Monitor Started.
    [2026-04-29 01:17:01] [INFO] Mount=/ Size=1007G Used=11G Avail=946G Usage=2%
    [2026-04-29 01:17:01] [INFO] Mount=/tmp Size=1007G Used=11G Avail=946G Usage=2%
    [2026-04-29 01:17:01] [INFO] Disk Monitor Completed.

## Author

Vidyasagar D — Senior Application Support Engineer
10+ years in investment banking and capital markets infrastructure.
