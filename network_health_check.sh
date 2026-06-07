#!/bin/bash

REPORT_FILE="network_report.txt"

{
echo "======================================="
echo "NETWORK HEALTH CHECK REPORT"
echo "======================================="
echo ""

echo "1. SERVER INFORMATION"
echo "Hostname      : $(hostname)"
echo "Current User  : $(whoami)"
echo "Date & Time   : $(date)"
echo ""

echo "2. NETWORK INFORMATION"

IP_ADDRESS=$(hostname -I | awk '{print $1}')
DEFAULT_GATEWAY=$(ip route | grep default | awk '{print $3}')
DNS_SERVER=$(grep "nameserver" /etc/resolv.conf | awk '{print $2}' | head -1)

echo "IP Address      : $IP_ADDRESS"
echo "Default Gateway : $DEFAULT_GATEWAY"
echo "DNS Server      : $DNS_SERVER"
echo ""

echo "3. INTERNET CONNECTIVITY"

if ping -c 4 8.8.8.8 > /dev/null 2>&1
then
    echo "Internet Connectivity : UP"
else
    echo "Internet Connectivity : DOWN"
fi

echo ""

echo "4. DNS RESOLUTION"

if nslookup google.com > /dev/null 2>&1
then
    echo "DNS Resolution : WORKING"
else
    echo "DNS Resolution : FAILED"
fi

echo ""

echo "5. WEBSITE AVAILABILITY"

for site in google.com github.com amazon.com
do
    if ping -c 2 $site > /dev/null 2>&1
    then
        echo "$site : UP"
    else
        echo "$site : DOWN"
    fi
done

echo ""
echo "======================================="
echo "Report Generated Successfully"
echo "======================================="

} | tee "$REPORT_FILE"