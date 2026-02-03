#!/bin/bash

# URL per gli IP di Cloudflare v4
CLOUDFLARE_IPS_URL_V4="https://www.cloudflare.com/ips-v4"

echo "🔄 Scaricando gli IP di Cloudflare..."
ips=$(curl -s "$CLOUDFLARE_IPS_URL_V4")

if [ -z "$ips" ]; then
    echo "❌ Errore: nessun IP di Cloudflare trovato."
    exit 1
fi

echo "🛡️  Aggiornando il firewall UFW..."

echo "✅ Consentendo solo gli IP Cloudflare sulla porta 80..."
while IFS= read -r ip; do
    echo "→ Consentito: $ip"
    sudo ufw allow from "$ip" to any port 80
done <<< "$ips"

echo "⛔ Bloccando tutto il traffico sulla porta 80..."
sudo ufw deny to any port 80

echo "⛔ Bloccando tutto il traffico sulla porta 443..."
sudo ufw deny to any port 443

echo "🔃 Ricaricando il firewall..."
sudo ufw reload

echo "✅ Firewall aggiornato: solo Cloudflare può accedere alla porta 80, tutto bloccato sulla 443."
