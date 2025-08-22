# Cloudflare Firewall Scripts

Bash scripts to allow traffic **only from Cloudflare** by updating Fail2ban and UFW rules.

## Scripts

- **update-cloudflare-ip.sh**  
  Whitelists Cloudflare IPv4/IPv6 ranges in Fail2ban (`jail.d/cloudflare-whitelist.local`) and restarts Fail2ban.

- **update-ufw-cloudflare-ip.sh**  
  Fetches Cloudflare IPv4 ranges, denies all traffic on port 80/443, and allows only Cloudflare IPs on port 80 (443 is blocked by default).

## Requirements
- Linux with `bash`
- `curl`
- `sudo` privileges
- Fail2ban (for whitelist script)
- UFW (for firewall script)

## Usage

```bash
# Make scripts executable
chmod +x update-cloudflare-ip.sh update-ufw-cloudflare-ip.sh

# Update Fail2ban whitelist
sudo ./update-cloudflare-ip.sh

# Update UFW rules (HTTP only)
sudo ./update-ufw-cloudflare-ip.sh
```

## Cron

```crontab
@daily /home/server/update-cloudflare-ip.sh
@daily /home/server/update-ufw-cloudflare-ip.sh
```

