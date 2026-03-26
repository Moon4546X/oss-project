#!/bin/bash
# Script 2: FOSS Package Inspector

PACKAGE="firefox"

if dpkg -l $PACKAGE &>/dev/null; then
    echo "$PACKAGE is installed."
    dpkg -s $PACKAGE | grep -E 'Version|Status|Description'
elif rpm -q $PACKAGE &>/dev/null; then
    echo "$PACKAGE is installed."
    rpm -qi $PACKAGE | grep -E 'Version|License|Summary'
else
    echo "$PACKAGE is NOT installed."
fi

case $PACKAGE in
    firefox) echo "Firefox: free and open-source web browser by Mozilla." ;;
    httpd)   echo "Apache: the web server that built the open internet." ;;
    mysql)   echo "MySQL: open source at the heart of millions of apps." ;;
    vlc)     echo "VLC: the universal open-source media player." ;;
    git)     echo "Git: distributed version control for developers." ;;
    *)       echo "No description available for $PACKAGE." ;;
esac
