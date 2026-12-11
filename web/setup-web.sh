#!/bin/bash
# VM2 - Apache. Executar dentro desta pasta, com sudo.
set -e
install -d /srv/http/cardeal
install -m 644 index.html /srv/http/cardeal/
install -m 644 cardeal.local.conf /etc/httpd/conf/extra/
cp -n /etc/httpd/conf/httpd.conf /etc/httpd/conf/httpd.conf.original || true
for L in 'ServerName www.cardeal.local' 'Include conf/extra/cardeal.local.conf'; do
  grep -qx "$L" /etc/httpd/conf/httpd.conf || echo "$L" >> /etc/httpd/conf/httpd.conf
done
apachectl configtest
systemctl enable httpd
systemctl restart httpd
