# MatchDay (local cricket scorer)
Offline-friendly cricket scoring web app (static HTML, data kept in the browser). Served by nginx in Docker on Ubuntu.

## First-time setup (Ubuntu server)
1. Push this folder to a Git repo (GitHub or Azure Repos).
2. `sudo bash setup-ubuntu.sh <repo-url>` (installs Docker, firewall, `deploy` user, starts app on port 80).
3. Create an SSH key for CI, put the public key in `/home/deploy/.ssh/authorized_keys`.

## Updates via DevOps
- GitHub Actions: add secrets `SERVER_HOST`, `SSH_PRIVATE_KEY`; every push to `main` runs `deploy.sh`.
- Azure DevOps: use `azure-pipelines.yml` with an SSH service connection `ubuntu-server`.
- `deploy.sh` pulls, rebuilds, checks `/healthz`, and rolls back if unhealthy.

## Manual control
`docker compose ps | logs -f | restart | down` inside `/home/deploy/cricket`. Edit `app/index.html` and push to update.

## Phones
Open the server address in Chrome (Android) or Safari (iPhone) and use Add to Home Screen. Install prompt and offline mode need HTTPS: set DOMAIN=your.domain in .env on the server and deploy.sh will use docker-compose.https.yml.
Data is stored per device (browser), use Data > Export backup to move it.
