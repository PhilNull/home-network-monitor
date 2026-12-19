#!/bin/bash

# Automated Home Network Scanner 
# Author: Phillip Null
# Purpose: Weekly network discovery and monitoring

# Determine project directory
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Load Local Configuration
CONFIG_FILE="$BASE_DIR/config.sh"

if [ ! -f "$CONFIG_FILE" ]; then
    echo "ERROR: Configuration file not found."
    echo "Copy config.example.sh to config.sh."
    exit 1
fi

source "$CONFIG_FILE"

if [ -z "$TARGET_NETWORK" ]; then
    echo "ERROR: Target network  is not configured."
    exit 1
fi

# Configure report and log locations
REPORT_DIR="$BASE_DIR/Reports"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
REPORT_FILE="$REPORT_DIR/${DATE}_network_scan.txt"
LOG_DIR="$BASE_DIR/Logs"
LOG_FILE="$LOG_DIR/execution.log"

mkdir -p "$REPORT_DIR" "$LOG_DIR" || exit 1

echo "Starting network scan..."
echo "Target network: $TARGET_NETWORK"
echo "Report location: $REPORT_FILE"

echo "========================================" > "$REPORT_FILE"
echo "HOME NETWORK SCAN REPORT" >> "$REPORT_FILE"
echo "Scan date: $(date)" >> "$REPORT_FILE"
echo "Target network: $TARGET_NETWORK" >> "$REPORT_FILE"
echo "=========================================" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "HOST DISCOVERY RESULTS" >> "$REPORT_FILE"

if nmap -sn "$TARGET_NETWORK" >> "$REPORT_FILE" 2>&1; then
    echo "[$(date)] Host discovery completed successfully." >> "$LOG_FILE"
else
    echo "[$(date)] Host discovery failed." >> "$LOG_FILE"
    exit 1
fi

echo "" >> "$REPORT_FILE"
echo "==========================================" >> "$REPORT_FILE"
echo "PORT AND SERVICE DISCOVERY" >> "$REPORT_FILE"
echo "===========================================" >> "$REPORT_FILE"

echo "Starting port and service scan..."

if nmap -sT -sV --version-light --top-ports 20 "$TARGET_NETWORK" >> "$REPORT_FILE" 2>&1; then
    echo "[$(date)] Port and service discovery completed successfully." >> "$LOG_FILE"
else
    echo "[$(date)] Port and service discovery failed." >> "$LOG_FILE"
    exit 1
fi

echo "" >> "$REPORT_FILE"
echo "Scan finished: $(date)" >> "$REPORT_FILE"

echo "Network scan finished."
echo "Report saved to: $REPORT_FILE"