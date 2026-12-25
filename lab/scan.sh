#!/bin/sh
# Check the four ports this lab cares about on one target.
printf 'TARGET: %s\nPORT\tSTATE\tSERVICE\tBANNER\n' "$1"
for p in 22 23 80 6379; do portscan -i "$1" -p "$p-$p" | grep -E '^[0-9]'; done
