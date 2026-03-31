#!/bin/bash
# Script 4: Process Monitor
# Author: Miti Kala | Course: Open Source Software

echo "======================================"
echo "        Process Monitor Report"
echo "======================================"

# -------- Top 5 Processes --------
echo "Top 5 Running Processes:"
echo "--------------------------------------"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

echo "--------------------------------------"

# -------- Check VLC Process --------
PROCESS="vlc"

if pgrep -x $PROCESS > /dev/null
then
    echo "$PROCESS is currently running."
else
    echo "$PROCESS is NOT running."
fi

echo "--------------------------------------"

# -------- System Load --------
echo "System Load Average:"
uptime

echo "======================================"
