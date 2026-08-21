#!/bin/bash

SERVER_NAME=$(hostname)
CURRENT_USER=$(whoami)
IP_ADDRESS=$(hostname -I)


echo "=== DevOps Pi Server Report ==="
echo "Server: $SERVER_NAME"
echo "User: $CURRENT_USER"
echo "IP: $IP_ADDRESS"
hostname -I
echo "KERNEL: "
uname -r -r

echo "Memory:"
free -h -h

LOG_FILE="$HOME/devops-lab/logs/server-monitor.log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

echo "Nginx Status: "

if systemctl is-active --quiet nginx
then 
	echo "Nginx is running"
	echo "$TIMESTAMP - nginx healthy"
	>> "$LOG_FILE"
else
	echo "Nginx is DOWN"
	echo "$TIMESTAMP - nginx down, attempting recovery" >> "$LOG_FILE"

	sudo systemctl start nginx

	if systemctl is-active --quiet nginx
	then
		echo "Nginx revovered successfully"
		echo "$TIMESTAMP -nginx recovered" >>"$LOG_FILE"
	else
		echo "ERROR: Nginx recovery failed"
		echo "$TIMESTAMP - nginx recovery FAILED" >> "$LOG_FILE"
	fi
fi
