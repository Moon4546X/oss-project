#!/bin/bash
# Script 4: Log File Analyzer
# Usage: ./script4_log_analyzer.sh <logfile> [keyword]

LOGFILE=$1
KEYWORD=${2:-"error"}
COUNT=0

# Check if file exists and is non-empty
if [ ! -f "$LOGFILE" ]; then echo "Error: $LOGFILE not found."; exit 1; fi
if [ ! -s "$LOGFILE" ]; then echo "Warning: $LOGFILE is empty."; exit 1; fi

while IFS= read -r LINE; do
    echo "$LINE" | grep -iq "$KEYWORD" && COUNT=$((COUNT + 1))
done < "$LOGFILE"

echo "Keyword '$KEYWORD' found $COUNT times in $LOGFILE"
echo ""
echo "Last 5 matching lines:"
grep -i "$KEYWORD" "$LOGFILE" | tail -5
