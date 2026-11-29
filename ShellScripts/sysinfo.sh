#!/bin/bash
# Author: Yuvraj Maan
# Script 2A: System Information Report (macOS compatible)

echo "=========================================="
echo "Name: Yuvraj Maan | Roll No: 2601730428 | Date: $(date)"
echo "=========================================="

CPU_MODEL=$(sysctl -n machdep.cpu.brand_string)
CPU_CORES=$(sysctl -n hw.ncpu)
echo "CPU Model: $CPU_MODEL"
echo "CPU Cores: $CPU_CORES"

TOTAL_RAM_BYTES=$(sysctl -n hw.memsize)
TOTAL_RAM_GB=$((TOTAL_RAM_BYTES / 1024 / 1024 / 1024))
PAGE_SIZE=$(vm_stat | awk '/page size of/ {print $8}')
FREE_PAGES=$(vm_stat | awk '/Pages free:/ {gsub(/\./,"",$3); print $3}')
INACTIVE_PAGES=$(vm_stat | awk '/Pages inactive:/ {gsub(/\./,"",$3); print $3}')
SPECULATIVE_PAGES=$(vm_stat | awk '/Pages speculative:/ {gsub(/\./,"",$3); print $3}')
AVAIL_MB=$(( ( (FREE_PAGES + INACTIVE_PAGES + SPECULATIVE_PAGES) * PAGE_SIZE ) / 1024 / 1024 ))
TOTAL_MB=$((TOTAL_RAM_GB * 1024))
USED_MB=$((TOTAL_MB - AVAIL_MB))
echo "Memory: Total=${TOTAL_RAM_GB} GB (${TOTAL_MB} MB) | Used=${USED_MB} MB | Free/Avail=${AVAIL_MB} MB"

echo "Top 3 Processes by CPU Usage:"
ps -Ao comm,%cpu -r | head -n 4

echo "=========================================="
echo "Report generated successfully."
