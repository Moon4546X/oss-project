#!/bin/bash
# Script 1: System Identity Report

STUDENT_NAME="Achintya Pratap Singh Rathore"
KERNEL=$(uname -r)
DISTRO=$(grep "^PRETTY_NAME" /etc/os-release | cut -d= -f2 | tr -d '"')

echo "==================================="
echo "  Open Source Audit — $STUDENT_NAME"
echo "==================================="
echo "Distribution : $DISTRO"
echo "Kernel       : $KERNEL"
echo "User         : $(whoami)"
echo "Home Dir     : $HOME"
echo "Uptime       : $(uptime -p)"
echo "Date/Time    : $(date)"
echo "==================================="
echo "This OS is covered under the GPL (GNU General Public License)."
