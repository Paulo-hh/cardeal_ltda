#!/bin/bash
# VM2 - dois IPs fixos na mesma placa. Executar com sudo.
set -e
nmcli -t -f NAME con show | grep -qx servidores || nmcli con add type ethernet ifname enp0s3 \
  con-name servidores ipv4.method manual \
  ipv4.addresses "192.168.10.10/24,192.168.10.20/24" ipv4.gateway 192.168.10.1 \
  ipv4.dns 192.168.10.1 ipv4.dns-search cardeal.local connection.autoconnect-priority 10
nmcli con up servidores
# Se o UFW estiver ativo, liberar a rede interna
if systemctl is-active --quiet ufw; then ufw allow from 192.168.10.0/24; fi
