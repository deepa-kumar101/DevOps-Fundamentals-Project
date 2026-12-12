#!/bin/bash

echo "=========================================="
echo "          SERVER HEALTH CHECK             "
echo "=========================================="
echo "Date & Time : $(date)"
echo "Hostname    : $(hostname)"
echo ""

echo "--- 1. Server Uptime ---"
uptime -p
echo ""

echo "--- 2. CPU Usage ---"
top -bn1 | grep "Cpu(s)" | awk '{print "CPU Load: " $2 + $4 "%"}'
echo ""

echo "--- 3. Memory Usage ---"
free -h
echo ""

echo "--- 4. Disk Usage ---"
df -h /
echo ""

echo "--- 5. Logged-in Users ---"
who
echo ""

echo "--- 6. Top 5 Running Processes (by CPU) ---"
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -n 6
echo "=========================================="
#!/bin/bash

echo "=========================================="
echo "          SERVER HEALTH CHECK             "
echo "=========================================="
echo "Date & Time : $(date)"
echo "Hostname    : $(hostname)"
echo ""

echo "--- 1. Server Uptime ---"
uptime -p
echo ""

echo "--- 2. CPU Usage ---"
top -bn1 | grep "Cpu(s)" | awk '{print "CPU Load: " $2 + $4 "%"}'
echo ""

echo "--- 3. Memory Usage ---"
free -h
echo ""

echo "--- 4. Disk Usage ---"
df -h /
echo ""

echo "--- 5. Logged-in Users ---"
who
echo ""

echo "--- 6. Top 5 Running Processes (by CPU) ---"
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -n 6
echo "=========================================="
