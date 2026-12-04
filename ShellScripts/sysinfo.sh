#!/bin/bash

# Name: Shaurya Sundriyal
# Roll Number: 2601730154
# Date: 04-12-2026

echo "================================"
echo "       SYSTEM INFORMATION"
echo "================================"

echo ""
echo "CPU Information:"
lscpu | grep "Model name" | head -1

echo ""
echo "Memory Information:"
free -h | awk 'NR==2 {print "Total RAM: " $2 "\nUsed RAM: " $3 "\nAvailable RAM: " $7}'

echo ""
echo "Top 3 Processes:"
ps aux --sort=-%cpu | head -4

echo ""
echo "Report generated successfully."