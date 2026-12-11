#!/bin/bash
# VM1 - rede interna, encaminhamento IPv4 e NAT. Executar: sudo bash setup-gateway.sh
set -e
WAN=enp0s3   # placa em NAT no VirtualBox
LAN=enp0s8   # placa na Rede Interna "rede-cardeal"

# IP fixo da LAN (cria o perfil apenas se ainda não existir)
nmcli -t -f NAME con show | grep -qx lan || nmcli con add type ethernet ifname $LAN con-name lan \
  ipv4.method manual ipv4.addresses 192.168.10.1/24 ipv4.never-default yes \
  connection.autoconnect-priority 10
nmcli con up lan

# UFW desativado para não conflitar com as regras abaixo
if systemctl is-active --quiet ufw; then ufw disable; systemctl disable --now ufw; fi

# Encaminhamento de pacotes, permanente
echo "net.ipv4.ip_forward=1" > /etc/sysctl.d/99-gateway.conf
sysctl --system

# ATENÇÃO: apaga as regras atuais das tabelas filter e nat
iptables -F
iptables -t nat -F
iptables -P FORWARD DROP
iptables -t nat -A POSTROUTING -s 192.168.10.0/24 -o $WAN -j MASQUERADE
iptables -A FORWARD -i $LAN -o $WAN -s 192.168.10.0/24 -j ACCEPT
iptables -A FORWARD -i $WAN -o $LAN -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT

# Persistência
iptables-save -f /etc/iptables/iptables.rules
systemctl enable iptables
