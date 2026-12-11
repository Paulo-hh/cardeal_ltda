#!/bin/bash
# VM1 - instalar os arquivos do BIND. Executar dentro desta pasta, com sudo.
set -e
cp -n /etc/named.conf /etc/named.conf.original || true
install -m 644 named.conf /etc/named.conf
install -m 640 -o root -g named db.cardeal.local db.192.168.10 /var/named/
named-checkconf -z /etc/named.conf
systemctl enable named
systemctl restart named
