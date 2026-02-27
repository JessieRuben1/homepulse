# HomePulse Setup Guide

## Prerequisites (Windows Host)
- [VirtualBox](https://www.virtualbox.org/wiki/Downloads) installed
- [Vagrant](https://www.vagrantup.com/downloads) installed
- Git for Windows (optional but recommended)

## First-Time Setup

```bash
# 1. Clone or create the Vagrant project on your Windows host
cd C:\Projects\homepulse-vagrant

# 2. Start the VM (first run downloads Ubuntu box ~500MB)
vagrant up

# 3. SSH into the VM
vagrant ssh

# 4. Navigate to the project folder
cd ~/homepulse

# 5. Copy and edit your .env file
cp .env.example .env
nano .env   # set GRAFANA_PASSWORD and your HOME_SUBNET

# 6. Start all services
docker compose up -d

# 7. Run the router discovery script
bash scripts/discover.sh

# 8. Open Grafana in your browser (on your Windows host)
#    http://192.168.56.10:3000   OR   http://localhost:3000
#    Login: admin / (your GRAFANA_PASSWORD)
```

## Daily Commands

| Task | Command (inside VM) |
|------|---------------------|
| Start services | `docker compose up -d` |
| Stop services | `docker compose down` |
| View logs | `docker compose logs -f` |
| Re-run discovery | `bash scripts/discover.sh` |
| Restart Prometheus | `docker compose restart prometheus` |

## Vagrant Commands (Windows host)

| Task | Command |
|------|---------|
| Start VM | `vagrant up` |
| Suspend VM | `vagrant suspend` |
| Shutdown VM | `vagrant halt` |
| Destroy & rebuild | `vagrant destroy && vagrant up` |
| SSH into VM | `vagrant ssh` |
