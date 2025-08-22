#!/bin/bash

JAILD_FILE="/etc/fail2ban/jail.d/cloudflare-whitelist.local"

# Inizia il file
echo "[DEFAULT]" > "$JAILD_FILE"
echo -n "ignoreip = 127.0.0.1/8 ::1" >> "$JAILD_FILE"

# Aggiunge gli IP v4
for range in $(curl -s https://www.cloudflare.com/ips-v4); do
    echo -n " $range" >> "$JAILD_FILE"
done

# Aggiunge gli IP v6
for range in $(curl -s https://www.cloudflare.com/ips-v6); do
    echo -n " $range" >> "$JAILD_FILE"
done

# Aggiunge una nuova riga alla fine
echo "" >> "$JAILD_FILE"

# Riavvia Fail2ban
systemctl restart fail2ban
echo "✅ IP Cloudflare aggiornati e Fail2ban riavviato"
