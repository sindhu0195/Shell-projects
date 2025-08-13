#!/bin/bash

# system_monitor.sh
# A basic script to monitor system performance.

# Colors for output
GREEN="\e[32m"
RED="\e[31m"
NC="\e[0m" # No Color

# Function to display system info
show_system_info() {
    echo -e "${GREEN}--- SYSTEM INFORMATION ---${NC}"
    echo "Hostname: $(hostname)"
    echo "Uptime: $(uptime -p)"
    echo "Date: $(date)"
    echo
}

# Function to display CPU usage
show_cpu_usage() {
    echo -e "${GREEN}--- CPU USAGE ---${NC}"
    top -bn1 | grep "Cpu(s)" | \
        awk '{print "CPU Load: " $2 + $4 "%"}'
    echo
}

# Function to display Memory usage
show_memory_usage() {
    echo -e "${GREEN}--- MEMORY USAGE ---${NC}"
    free -h | awk 'NR==2{printf "Memory Used: %s / %s (%.2f%%)\n", $3,$2,$3*100/$2 }'
    echo
}

# Function to display Disk usage
show_disk_usage() {
    echo -e "${GREEN}--- DISK USAGE ---${NC}"
    df -h --total | grep 'total' | \
        awk '{print "Disk Used: " $3 " / " $2 " (" $5 ")"}'
    echo
}

# Function to display running processes
show_top_processes() {
    echo -e "${GREEN}--- TOP PROCESSES (by CPU) ---${NC}"
    ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6
    echo
}

# Call the functions
clear
show_system_info
show_cpu_usage
show_memory_usage
show_disk_usage
show_top_processes

