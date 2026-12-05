#!/bin/bash
# Author: Piyush Bindal (Roll No: 2601010083)
# Description: Prints a formatted system information report.

echo "=============================================="
echo " System Report"
echo " Name      : Piyush Bindal"
echo " Roll No   : 2601010083"
echo " Date      : $(date '+%A, %d %B %Y %H:%M:%S')"
echo "=============================================="

echo
echo "--- CPU ---"
CPU_MODEL=$(lscpu | awk -F': *' '/Model name/ {print $2; exit}')
CORES=$(lscpu | awk -F': *' '/^Core\(s\) per socket/ {c=$2} /^Socket\(s\)/ {s=$2} END {print c*s}')
THREADS=$(nproc)
echo "Model   : $CPU_MODEL"
echo "Cores   : $CORES ($THREADS threads)"

echo
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total   : " $2 "\nUsed    : " $3}'

echo
echo "--- Top 3 Processes by CPU ---"
ps aux | sort -nrk 3,3 | head -3 | awk '{printf "PID %-8s CPU %5s%%  %s\n", $2, $3, $11}'

echo
echo "=============================================="
echo " Report generated successfully."
echo "=============================================="
