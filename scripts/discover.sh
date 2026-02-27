#!/usr/bin/env bash
# =============================================================================
# HomePulse — Router Auto-Discovery
# Detects the default gateway, confirms SNMP is available,
# and updates prometheus.yml with the correct router IP.
# =============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROM_CONFIG="$SCRIPT_DIR/../prometheus/prometheus.yml"

log() { echo "[discover] $1"; }

# Detect default gateway
GATEWAY=$(ip route | grep default | awk '{print $3}' | head -1)

if [ -z "$GATEWAY" ]; then
  log "ERROR: Could not detect default gateway. Are you connected to a network?"
  exit 1
fi

log "Default gateway detected: $GATEWAY"

# Test SNMP connectivity on the gateway
if snmpwalk -v2c -c public -t 3 "$GATEWAY" 1.3.6.1.2.1.1.5 &>/dev/null; then
  log "SNMP confirmed on $GATEWAY"
  ROUTER_FOUND=true
else
  log "SNMP not responding on $GATEWAY (router may not support it, or community string differs)"
  ROUTER_FOUND=false
fi

# Update prometheus.yml with the discovered IP
if [ "$ROUTER_FOUND" = true ]; then
  sed -i "s|- targets: \['[0-9.]*'\]    # ROUTER_IP|- targets: ['$GATEWAY']    # ROUTER_IP|" "$PROM_CONFIG"
  log "prometheus.yml updated with router IP: $GATEWAY"

  # Reload Prometheus config without restart (if running)
  if docker compose -f "$SCRIPT_DIR/../docker-compose.yml" ps prometheus | grep -q "Up"; then
    curl -s -X POST http://localhost:9090/-/reload && log "Prometheus config reloaded."
  fi
else
  log "Skipping prometheus.yml update — SNMP not available on $GATEWAY"
  log "Tip: Enable SNMP on your router (usually under Administration > SNMP)"
  log "     then re-run this script."
fi
