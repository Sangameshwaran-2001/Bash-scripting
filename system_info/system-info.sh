#!/bin/bash
echo "==============================="
echo "	  SYSTEM INFORMATION	     "
echo "==============================="
echo 
echo "[ SYSTEM DETAILS]"
echo "Hostname: $(hostname)"
 source /etc/os-release
echo "OS: $NAME $VERSION_ID "
KERNEL=$(uname -r | cut -d. -f1,2)
echo "Kernel: $KERNEL"
echo "Architecture:" $(uname -m)
echo
echo "==============================="
echo "[ CPU INFORMATION]"
echo "==============================="
CPU_MODEL=$(lscpu | grep "Model name"|cut -d: -f2| xargs)
echo "CPU MODEL: $CPU_MODEL"
echo "CPU CORE: $(nproc)"
cpu_usage=$(mpstat 1 1 | awk '/Average:/ && $NF ~/^[0-9.]+$/ {print 100- $NF}')
echo "CPU Usage: $cpu_usage%"
echo
echo "==============================="
echo "[ MEMORY INFORMATION ]"
echo "==============================="
Total_ram=$(free -h| awk '/Mem:/ {print $2}')
echo "Total RAM: $Total_ram"
used_ram=$(free -h|awk '/Mem:/ {print $3}')
echo "Used RAM: $used_ram"
available_ram=$(free -h|awk '/Mem:/ {print $7}')
echo "Available RAM: $available_ram"
echo "==============================="
echo "[ STORAGE INFORMATION ]"
echo "==============================="
total_storage=$(df -h | awk 'NR==2 {print $2}')
echo "Total storage: $total_storage"
used_storage=$(df -h | awk 'NR==2 {print $3}')
echo "Used Storage: $used_storage"
free_storage=$(df -h | awk 'NR==2 {print $4}')
echo "Free Storage: $free_storage"
echo
echo "==============================="
echo "[ NETWORK INFORMATION ]"
echo "==============================="
private_ip=$(ip -4 route get 1.1.1.1 | awk '{for(i=1;i<=NF;i++) if($i=="src") print $(i+1)}'| sed -E 's/^([0-9]+\.[0-9]+)\.[0-9]+\.[0-9]+$/\1.*.*/')
echo "Private IP: $private_ip"
public_ip=$(curl -s --max-time 5 https://api.ipify.org | sed -E 's/^([0-9]+\.[0-9]+)\.[0-9]+\.[0-9]+$/\1.*.*/')
echo "Public IP: $public_ip"
gate_way=$(ip -4 route | awk '/default/ {print $3; exit}')
echo "Gateway: $gate_way"
echo
echo "==============================="
echo "[ SYSTEM STATUS ]"
echo "==============================="
up_time=$(uptime | awk '{print $3}' | sed 's/,//')
echo "Uptime: $up_time"
log_in_user=$(uptime | awk '{print $4}')
echo "Logged-in Users: $log_in_user"
running_process=$(ps -e --no-headers | wc -l)
echo "Running Process: $running_process"
