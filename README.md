# HomePulse

> Self-hosted home WiFi monitoring — Simple View for the family, Technical View for you.

## Quick Start

```bash
vagrant up          # start the VM
vagrant ssh         # connect to it
cd ~/homepulse
docker compose up -d
# Open http://192.168.56.10:3000 in your browser
```

## Stack
- **Prometheus** — metrics database
- **Grafana** — dashboards (port 3000)
- **Node Exporter** — server stats
- **SNMP Exporter** — router stats
- **Docker Compose** — one command to rule them all

## Docs
- [Setup Guide](docs/setup.md)
- [Adding Routers](docs/adding-routers.md)

---
*See the full project plan for architecture details and phased roadmap.*
