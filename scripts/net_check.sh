#!/bin/bash
#
# net_check.sh - Check internet connectivity and print a timestamped log.
#
# Usage: ./net_check.sh [host]
#
# Sends a few ping packets to the given host (default: 8.8.8.8) and reports
# whether the connection is up or down, with a timestamp for each log line.

HOST="${1:-8.8.8.8}"

# Make sure the 'ping' command is available before we try to use it.
if ! command -v ping >/dev/null 2>&1; then
    echo "Error: 'ping' is not installed on this system." >&2
    exit 1
fi

# Small helper that prints a log line with the current date and time.
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1"
}

log "Checking internet connectivity to $HOST ..."

# Send 3 packets and wait up to 3 seconds for a reply.
if ping -c 3 -W 3 "$HOST" >/dev/null 2>&1; then
    log "SUCCESS: $HOST is reachable. Internet connection is UP."
    exit 0
else
    log "FAILURE: $HOST is not reachable. Internet connection is DOWN."
    exit 1
fi
