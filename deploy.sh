#!/usr/bin/env bash
# Runs ON the Ubuntu server: pull latest code, rebuild, restart. Rolls back on failed health check.
set -euo pipefail
cd "$(dirname "$0")"
[ -f .env ] && . ./.env
F=docker-compose.yml; [ -n "${DOMAIN:-}" ] && F=docker-compose.https.yml
PREV=$(git rev-parse HEAD)
git pull --ff-only
docker compose -f "$F" up -d --build
for i in $(seq 1 15); do
  curl -fsk http://127.0.0.1/healthz >/dev/null && { echo "Deployed $(git rev-parse --short HEAD)"; docker image prune -f >/dev/null; exit 0; }
  sleep 2
done
echo "Health check failed, rolling back to $PREV"; git reset --hard "$PREV"; docker compose -f "$F" up -d --build; exit 1
