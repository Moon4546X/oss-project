#!/bin/bash
# Script 5: Open Source Manifesto Generator

# Alias demo
alias today='date "+%d %B %Y"'

echo "Answer three questions to generate your manifesto."
read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

OUTPUT="manifesto_$(whoami).txt"

echo "=== Open Source Manifesto ===" > $OUTPUT
echo "Generated on: $(date '+%d %B %Y')" >> $OUTPUT
echo "I believe in open source because tools like $TOOL prove that collaboration works." >> $OUTPUT
echo "To me, freedom means $FREEDOM — the right to use, study, modify, and share software." >> $OUTPUT
echo "If I could build one thing for the world, it would be $BUILD." >> $OUTPUT

echo "Manifesto saved to $OUTPUT"
cat $OUTPUT
