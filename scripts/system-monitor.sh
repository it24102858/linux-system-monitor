#!/bin/bash


# Linux System Health Monitor

echo "================================"
echo "       SYSTEM HEALTH REPORT"
echo "================================"

echo ""
echo "Date and Time:"
date

echo ""
echo "Hostname:"
hostname

echo ""
echo "CPU Information:"
lscpu | grep "Model name"

echo ""
echo "Memory Usage:"
free -h

echo ""
echo "Disk Usage:"
df -h /

echo ""
echo "System Uptime:"
uptime


echo ""
echo "Resource Health Checks:"


#Calculate memory usage
memory_usage=$(free | awk '/Mem:/ {printf "%.0f",$3/$2*100}')

#Calculate disk usage
disk_usage=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')

#Check memory
if [ "$memory_usage" -ge 90 ]; then
    echo "CRITICAL: Memory usage is ${memory_usage}%"
elif [ "$memory_usage" -ge 80 ]; then
    echo "WARNING: Memory usage is ${memory_usage}%"
else
    echo "OK: Memory usage is ${memory_usage}%"
fi


#Check disk
if [ "$disk_usage" -ge 90 ]; then
    echo "CRITICAL: Disk usage is ${disk_usage}%"
elif [ "$disk_usage" -ge 80 ]; then
    echo "WARNING: Disk usage is ${disk_usage}%"
else
    echo "OK: Disk usage is ${disk_usage}%"
fi 


echo ""
echo "================================"
echo "       MONITORING COMPLETE"
echo "================================"
