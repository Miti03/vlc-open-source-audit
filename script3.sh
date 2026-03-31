#!/bin/bash
# Script 3: Directory Audit
# Author: Miti Kala | Course: Open Source Software

echo "======================================"
echo "        Directory Audit Report"
echo "======================================"

# -------- Directory Input --------
DIR="."

echo "Checking files in directory: $DIR"
echo "--------------------------------------"

# -------- Loop through files --------
for file in $DIR/*; do
    
    if [ -f "$file" ]; then
        echo "File: $(basename $file)"
        
        # -------- Check Permissions --------
        if [ -r "$file" ]; then
            echo "Readable: Yes"
        else
            echo "Readable: No"
        fi
        
        if [ -w "$file" ]; then
            echo "Writable: Yes"
        else
            echo "Writable: No"
        fi
        
        if [ -x "$file" ]; then
            echo "Executable: Yes"
        else
            echo "Executable: No"
        fi
        
        echo "--------------------------------------"
    fi

done

echo "======================================"
