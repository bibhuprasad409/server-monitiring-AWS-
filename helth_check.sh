#!/bin/bash

echo "======================================"
echo "       SERVER HEALTH REPORT"
echo "======================================"
echo "Date & Time : $(date)"
echo "Hostname    : $(hostname)"
echo "Uptime      : $(uptime -p)"
echo "Current User: $(whoami)"
echo "======================================"

echo ""
echo "🔵 CPU LOAD"
echo "--------------------------------------"
uptime | awk -F'load average:' '{ print "Load Average:" $2 }'

echo ""
echo "🟢 MEMORY USAGE"
echo "--------------------------------------"
free -h | awk 'NR==2{printf "RAM Used: %s / %s (%.2f%%)\n", $3,$2,$3*100/$2 }'

echo ""
echo "🟡 DISK USAGE"
echo "--------------------------------------"
df -h | awk '$NF=="/"{printf "Root Disk Used: %d/%dGB (%s)\n", $3,$2,$5}'

echo ""
echo "🔴 TOP 5 MEMORY CONSUMING PROCESSES"
echo "--------------------------------------"
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%mem | head -n 6

echo ""
echo "🟣 TOP 5 CPU CONSUMING PROCESSES"
echo "--------------------------------------"
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -n 6

echo ""
echo "🌐 NETWORK STATUS"
echo "--------------------------------------"
ip -br a

echo ""
echo "📡 ACTIVE CONNECTIONS (Top 5)"
netstat -tunapl 2>/dev/null | head -n 10

echo ""
echo "======================================"
echo "        REPORT COMPLETED"
echo "======================================"
