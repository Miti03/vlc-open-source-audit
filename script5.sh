#!/bin/bash
# Script 5: Disk Usage & Storage Audit
# Author: Miti Kala | Course: Open Source Software

echo "======================================"
echo "      Disk Usage Audit Report"
echo "======================================"

# -------- Disk Space --------
echo "Disk Space Usage:"
echo "--------------------------------------"
df -h

echo "--------------------------------------"

# -------- Largest Files --------
echo "Top 5 Largest Files in Current Directory:"
du -ah . 2>/dev/null | sort -rh | head -n 5

echo "--------------------------------------"

# -------- Directory Size --------
echo "Total Size of Current Directory:"
du -sh .

echo "--------------------------------------"

# -------- Warning if Disk Full --------
USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ $USAGE -gt 80 ]; then
    echo "Warning: Disk usage is above 80%!"
else
    echo "Disk usage is under control."
fi

echo "======================================"
