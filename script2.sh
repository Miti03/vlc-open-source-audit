#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Miti Kala | Course: Open Source Software

# -------- Variable --------
PACKAGE="vlc"

echo "======================================"
echo "     FOSS Package Inspector"
echo "======================================"

# -------- Check Installation --------
if dpkg -l | grep -qw $PACKAGE; then
    echo "$PACKAGE is installed."
    echo "--------------------------------------"
    
    # Show package details
    dpkg -s $PACKAGE | grep -E 'Version|Maintainer|Description'
else
    echo "$PACKAGE is NOT installed."
fi

echo "--------------------------------------"

# -------- Case Statement --------
case $PACKAGE in
    vlc) 
        echo "VLC: a powerful open-source media player that supports almost all formats" 
        ;;
    firefox) 
        echo "Firefox: an open-source web browser focused on privacy" 
        ;;
    mysql) 
        echo "MySQL: an open-source database system widely used in applications" 
        ;;
    git) 
        echo "Git: a distributed version control system for tracking code changes" 
        ;;
    *) 
        echo "No information available for this package" 
        ;;
esac

echo "======================================"
