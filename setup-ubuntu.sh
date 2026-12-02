#!/usr/bin/env bash
# One-time setup on a fresh Ubuntu 22.04/24.04 server. Usage: sudo bash setup-ubuntu.sh <git-repo-url>
set -euo pipefail
REPO="${1:?Pass your git repo URL}"
apt-get update && apt-get install -y ca-certificates curl git ufw
curl -fsSL https://get.docker.com | sh
ufw allow OpenSSH && ufw allow 80/tcp && ufw --force enable
id deploy &>/dev/null || adduser --disabled-password --gecos "" deploy
usermod -aG docker deploy
sudo -u deploy git clone "$REPO" /home/deploy/cricket || true
sudo -u deploy bash -c 'cd /home/deploy/cricket && docker compose up -d --build'
echo "Done. App is on http://<server-ip>/ . Add the CI public key to /home/deploy/.ssh/authorized_keys"
