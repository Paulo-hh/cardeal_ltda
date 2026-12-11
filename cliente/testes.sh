#!/bin/bash
# VM3 - testes de funcionamento (cliente DHCP). Executar na pasta inicial do usuario.
ip -br addr; ip route
ping -c 4 192.168.10.1
ping -c 4 8.8.8.8
dig www.cardeal.local +short
dig archlinux.org +short
curl -I https://archlinux.org
curl http://www.cardeal.local
echo "Teste Samba - Cardeal Ltda" > teste-samba.txt
smbclient //files.cardeal.local/publico -N -c 'put teste-samba.txt; ls'
smbclient //files.cardeal.local/publico -N -c 'get teste-samba.txt retorno.txt'
cmp teste-samba.txt retorno.txt && echo "Arquivos iguais"
printf 'From: ana@cardeal.local\nTo: bruno@cardeal.local\nSubject: Teste Cardeal\n\nEnvio de teste da VM cliente.\n' > email.txt
curl -v --crlf smtp://mail.cardeal.local:25/cliente.cardeal.local \
  --mail-from ana@cardeal.local --mail-rcpt bruno@cardeal.local -T email.txt
curl -u bruno 'imap://mail.cardeal.local/INBOX;MAILINDEX=1'
