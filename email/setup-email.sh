#!/bin/bash
# VM2 - Postfix e Dovecot. Executar dentro desta pasta, com sudo.
set -e
cp -n /etc/postfix/main.cf /etc/postfix/main.cf.original || true
postconf -e 'myhostname = mail.cardeal.local' 'mydomain = cardeal.local' 'myorigin = $mydomain'
postconf -e 'inet_interfaces = all' 'inet_protocols = ipv4'
postconf -e 'mydestination = $myhostname, localhost.$mydomain, localhost, $mydomain'
postconf -e 'mynetworks = 127.0.0.0/8, 192.168.10.0/24' 'home_mailbox = Maildir/'
newaliases
postfix check

# Usuarios de teste; as senhas são digitadas na execução e não ficam no script
for U in ana bruno; do
  id $U >/dev/null 2>&1 || { useradd -m -s /usr/bin/nologin $U; passwd $U; }
done

mkdir -p /etc/dovecot
[ -f /etc/dovecot/dovecot.conf ] && cp -n /etc/dovecot/dovecot.conf /etc/dovecot/dovecot.conf.original || true
install -m 644 dovecot.conf /etc/dovecot/dovecot.conf
doveconf -n
systemctl enable postfix dovecot
systemctl restart postfix dovecot
