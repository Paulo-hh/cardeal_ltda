#!/bin/bash
# VM1 - Kea DHCPv4 (pacote: kea). Executar dentro desta pasta, com sudo.
set -e
cp -n /etc/kea/kea-dhcp4.conf /etc/kea/kea-dhcp4.conf.original || true
install -m 644 kea-dhcp4.conf /etc/kea/kea-dhcp4.conf
kea-dhcp4 -t /etc/kea/kea-dhcp4.conf
if systemctl is-enabled --quiet dhcpd4 2>/dev/null; then systemctl disable --now dhcpd4; fi
systemctl enable kea-dhcp4
systemctl restart kea-dhcp4
