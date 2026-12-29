#!/usr/bin/env bash

# Bash: сбор базовой инфы о системе и сети

# Версия OC и время работы, 
# IP-адрес, MAC-адрес, имя хоста, имя пользователя,
# свободное место на дисках и загрузка RAM памяти,
# проверка DNS и доступность сети (ping 8.8.8.8/google.com),
# статус ключевых служб Windows, 
# вывод результата в терминал и сохранение в текстовый файл с датой, report-2026-12.26.txt

#System Information

OS_NAME=$(grep -oP '(?<=^PRETTY_NAME=").*' /etc/os-release | tr -d '"')
#grep -oP это команда для поиска и извлечения текста, -o выводит только совпадения, -P включает регулярные выражения
KERNEL=$(uname -r)
UPTIME=$(uptime -p)
LAST_BOOT=$(uptime -s)

echo ""
echo "System Information:"
echo "Hostname : $(hostname)"
echo "Username : $(whoami)"
echo "OS Name  : $OS_NAME"
echo "Kernel   : $KERNEL"
echo "Lastboot : $LAST_BOOT"
echo "Uptime   : $UPTIME"

# Network Connectivity Check

echo ""
echo "Network Connectivity Check:"
if ping -c 2 -W 2 8.8.8.8 > /dev/null 2>&1; then
    echo "Ping to 8.8.8.8: OK"
else
    echo "Ping to 8.8.8.8: FAIL"
fi

if ping -c 2 -W 2 google.com > /dev/null 2>&1; then
    echo "Ping to google.com: OK"
else
    echo "Ping to google.com: FAIL"
fi

# Disk Space Information

echo ""
echo "Disk Space Information:"
df -h -x tmpfs -x devtmpfs -x squashfs

# Service Status Check

echo ""
echo "Service Status Check:"
SERVICES=("ssh" "cron" "nginx" "mysql" "docker")
for SERVICE in "${SERVICES[@]}"; do
    if systemctl is-active --quiet "$SERVICE"; then
        echo "$SERVICE: Active"
    else
        echo "$SERVICE: Inactive"
    fi
done