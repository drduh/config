#!/bin/sh
# https://github.com/drduh/config/blob/main/scripts/dnsmasq-dhcp.sh
touch /var/log/dnsmasq-dhcp
printf '%s -- %s %s %s %s\n' \
  "$(date)" "$1" "$2" "$3" "$4" >> /var/log/dnsmasq-dhcp
