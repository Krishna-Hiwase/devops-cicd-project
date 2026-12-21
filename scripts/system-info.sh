#!/bin/bash

echo "===== SYSTEM INFORMATION ====="

echo "Hostname:"
hostname

echo "Current User:"
whoami

echo "Disk Usage:"
df -h

echo "Memory Usage:"
free -h

echo "CPU Information:"
nproc

echo "Running Processes:"
ps aux | head

echo "=============================="
