#!/bin/bash
# Script 1: System Identity Report
# Author: Miti Kala | Course: Open Source Software

# -------- Variables --------
STUDENT_NAME="Miti Kala"
SOFTWARE_CHOICE="VLC Media Player"

# -------- System Info --------
KERNEL=$(uname -r)
USER_NAME=$(whoami)
HOME_DIR=$HOME
UPTIME=$(uptime -p)
DATE_TIME=$(date)

# Get Linux Distribution Name
DISTRO=$(grep '^PRETTY_NAME=' /etc/os-release | cut -d= -f2 | tr -d '"')

# -------- Display Output --------
echo "======================================"
echo "   Open Source Audit — $STUDENT_NAME"
echo "======================================"

echo "Software Chosen : $SOFTWARE_CHOICE"
echo "--------------------------------------"

echo "Linux Distro    : $DISTRO"
echo "Kernel Version  : $KERNEL"
echo "User            : $USER_NAME"
echo "Home Directory  : $HOME_DIR"
echo "System Uptime   : $UPTIME"
echo "Date & Time     : $DATE_TIME"

echo "--------------------------------------"
echo "License Info    : Linux OS is typically licensed under GPL (General Public License)"
echo "======================================"
