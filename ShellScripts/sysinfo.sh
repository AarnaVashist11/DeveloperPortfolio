#!/usr/bin/env bash
# Author: Aarna Vashist 2601730401
# Description: Prints a formatted system information report.

NAME="Aarna Vashist"
ROLL_NO="2601730401"
CURRENT_DATE=$(date "+%Y-%m-%d %H:%M:%S")

# CPU model and cores (lscpu with /proc/cpuinfo fallback)
CPU_MODEL=$(lscpu 2>/dev/null | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
if [ -z "$CPU_MODEL" ]; then
    CPU_MODEL=$(awk -F: '/model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo 2>/dev/null)
fi

CPU_CORES=$(nproc 2>/dev/null || lscpu 2>/dev/null | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')

# Total and used memory using free -h and awk
MEM_SUMMARY=$(free -h 2>/dev/null | awk '/^Mem:/ {print "Total: " $2 ", Used: " $3}')

echo "============================================================"
echo "Name: $NAME | Roll No: $ROLL_NO | Date: $CURRENT_DATE"
echo "============================================================"
echo "CPU Model : ${CPU_MODEL:-Unavailable}"
echo "CPU Cores : ${CPU_CORES:-Unavailable}"
echo "Memory    : ${MEM_SUMMARY:-Unavailable}"
echo ""
echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --no-headers 2>/dev/null | sort -k3 -nr | head -n 3
echo "============================================================"
echo "Report generated successfully."
