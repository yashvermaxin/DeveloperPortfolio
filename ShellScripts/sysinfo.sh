#!/bin/bash
# Author: Yash Verma | Roll No: 2601010064 | Capstone Q2 Script 2A

echo "=========================================="
echo "System Information Report | Name: Yash Verma | Roll No: 2601010064 | Date: $(date)"
echo "=========================================="

echo ""
echo "--- CPU Information ---"
lscpu | grep -E "Model name|CPU\(s\):" || grep -E "model name|cpu cores" /proc/cpuinfo | head -n 4

echo ""
echo "--- Memory Usage ---"
free -h | awk 'NR==1 || /^Mem:/ {print $0}'

echo ""
echo "--- Top 3 Processes by CPU Usage ---"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 4

echo ""
echo "=========================================="
echo "Report generated successfully"
