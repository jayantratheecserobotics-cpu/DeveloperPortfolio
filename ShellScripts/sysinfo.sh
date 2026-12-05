#!/bin/bash
# Author: Your Name

echo "=============================================="
echo " Name: Your Name | Roll No: XXXX | Date: $(date)"
echo "=============================================="

echo -e "\n--- CPU ---"
echo "Model: $(lscpu | grep 'Model name' | cut -d: -f2 | xargs)"
echo "Cores: $(nproc)"

echo -e "\n--- Memory ---"
free -h | awk '/^Mem:/ {print "Total: " $2 "   Used: " $3}'

echo -e "\n--- Top 3 Processes by CPU ---"
ps aux | sort -nrk 3 | head -3 | awk '{print "PID:" $2 "  CPU:" $3 "%  CMD:" $11}'

echo -e "\nReport generated successfully."
