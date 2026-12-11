#!/bin/bash
# VM2 - Samba. Executar dentro desta pasta, com sudo.
set -e
install -d -o nobody -g nobody -m 0775 /srv/samba/publico
mkdir -p /etc/samba
[ -f /etc/samba/smb.conf ] && cp -n /etc/samba/smb.conf /etc/samba/smb.conf.original || true
install -m 644 smb.conf /etc/samba/smb.conf
testparm -s
systemctl enable smb
systemctl restart smb
