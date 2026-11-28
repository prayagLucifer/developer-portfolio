#!/bin/bash
# Author: Prayag Bhatia

echo "================================"
echo "       SYSTEM INFORMATION"
echo "================================"

echo "Student Name: Prayag Bhatia"
echo "Roll Number: 2601660004"
echo "Date: $(date)"

echo
echo "CPU Model:"
grep -m1 "model name" /proc/cpuinfo | cut -d: -f2

echo "CPU Cores: $(nproc)"

echo
echo "Memory Information:"
free -h | awk '/^Mem:/ {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo
echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --sort=-%cpu |
awk 'NR == 1 {print; next}
$2 != "ps" && $2 != "awk" && $2 != "tee" && $2 != "sysinfo.sh" {
    print
    count++
    if (count == 3) exit
}'

echo
echo "Report generated successfully."
