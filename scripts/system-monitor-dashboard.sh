#!/bin/bash

# Linux System Monitor - Live Dashboard

# Colours
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
RESET='\033[0m'

# Check whether one-time mode was requested
RUN_ONCE=false

case "${1:-}" in
    "")
        ;;
    --once)
        RUN_ONCE=true
        ;;
    *)
        echo "Usage: $0 [--once]"
        exit 2
        ;;
esac

# Display a progress bar
progress_bar() {
    local percentage=$1
    local width=30
    local filled=$((percentage * width / 100))

    printf "["
    for ((i=0; i<width; i++)); do
        if ((i < filled)); then
            printf "#"
        else
            printf "-"
        fi
    done
    printf "]"
}

# Display health status
health_status() {
    local value=$1

    if ((value >= 90)); then
        printf '%b' "${RED}CRITICAL${RESET}"
    elif ((value >= 80)); then
        printf '%b' "${YELLOW}WARNING ${RESET}"
    else
        printf '%b' "${GREEN}OK      ${RESET}"
    fi
}

# Read CPU statistics
read_cpu() {
    read -r _cpu user nice system idle iowait irq softirq steal rest < /proc/stat
    CPU_IDLE=$((idle + iowait))
    CPU_TOTAL=$((user + nice + system + idle + iowait + irq + softirq + steal))
}

# Calculate live CPU usage
get_cpu_usage() {
    read_cpu
    local previous_idle=$CPU_IDLE
    local previous_total=$CPU_TOTAL

    sleep 1

    read_cpu

    local total_diff=$((CPU_TOTAL - previous_total))
    local idle_diff=$((CPU_IDLE - previous_idle))

    if ((total_diff > 0)); then
        CPU_USAGE=$(( (total_diff - idle_diff) * 100 / total_diff ))
    else
        CPU_USAGE=0
    fi
}

# Stop dashboard with Ctrl+C
trap 'printf "\nDashboard stopped.\n"; exit 0' INT

# Main dashboard loop
while true; do

    get_cpu_usage

    MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100}')
    DISK_USAGE=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')
    UPTIME=$(uptime -p)

    # Clear screen only when running in a terminal
    if [[ -t 1 ]]; then
        clear
    fi

    printf '%b' "$CYAN"
    echo "=============================================="
    echo "          LINUX SYSTEM MONITOR"
    echo "=============================================="
    printf '%b' "$RESET"

    echo ""
    echo "Hostname : $(hostname)"
    echo "Date     : $(date)"
    echo "Uptime   : $UPTIME"

    echo ""
    echo "--------------- RESOURCE USAGE ---------------"

    echo ""
    printf "CPU Usage    : "
    progress_bar "$CPU_USAGE"
    printf " %3s%%  " "$CPU_USAGE"
    health_status "$CPU_USAGE"
    echo ""

    printf "Memory Usage : "
    progress_bar "$MEMORY_USAGE"
    printf " %3s%%  " "$MEMORY_USAGE"
    health_status "$MEMORY_USAGE"
    echo ""

    printf "Disk Usage   : "
    progress_bar "$DISK_USAGE"
    printf " %3s%%  " "$DISK_USAGE"
    health_status "$DISK_USAGE"
    echo ""

    echo ""
    echo "--------------- SYSTEM INFORMATION ------------"
    echo "CPU Model:"
    lscpu | grep "Model name" | head -n 1

    echo ""
    echo "Memory Details:"
    free -h

    echo ""
    echo "Disk Details:"
    df -h /

    echo ""
    echo "=============================================="
    echo " Refreshing every 2 seconds"
    echo " Press CTRL + C to exit"
    echo "=============================================="

    # Exit after one display when --once is used
    if [[ "$RUN_ONCE" == true ]]; then
        break
    fi

    sleep 2

done

