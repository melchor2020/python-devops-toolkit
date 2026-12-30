#!/usr/bin/env bash
set -euo pipefail

echo "=== Linux Hardening Audit ==="
echo "Host: $(hostname) | Date: $(date -u +"%Y-%m-%dT%H:%M:%SZ")"

# 1. SSH configuration check
if [ -f /etc/ssh/sshd_config ]; then
  ROOT_LOGIN=$(grep -E "^PermitRootLogin" /etc/ssh/sshd_config | awk '{print $2}' || echo "not_set")
  PASS_AUTH=$(grep -E "^PasswordAuthentication" /etc/ssh/sshd_config | awk '{print $2}' || echo "not_set")
  echo "[SSH] PermitRootLogin=${ROOT_LOGIN} | PasswordAuthentication=${PASS_AUTH}"
else
  echo "[SSH] /etc/ssh/sshd_config not found"
fi

# 2. Firewall status
if command -v ufw >/dev/null 2>&1; then
  echo "[FIREWALL] UFW: $(ufw status | head -n 1)"
elif command -v nft >/dev/null 2>&1; then
  echo "[FIREWALL] nftables installed"
else
  echo "[FIREWALL] WARNING: No UFW or nftables detected"
fi

# 3. Disk usage check
df -h / | awk 'NR==2 {print "[DISK] Root usage: " $5 " (" $4 " free)"}'

# 4. Pending updates (Debian/Ubuntu)
if command -v apt-get >/dev/null 2>&1; then
  UPDATES=$(apt-get -s upgrade 2>/dev/null | grep -c "^Inst" || true)
  echo "[UPDATES] Pending apt upgrades: ${UPDATES}"
fi

echo "=== Audit Completed ==="
