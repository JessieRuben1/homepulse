#!/usr/bin/env bash
# Quick check: is your router reachable?

GATEWAY=$(ip route | grep default | awk '{print $3}' | head -1)

echo "Testing connectivity to $GATEWAY..."

if ping -c 3 -W 2 "$GATEWAY" &>/dev/null; then
  echo "✓ Router at $GATEWAY is reachable"
else
  echo "✗ Router at $GATEWAY is NOT reachable"
  exit 1
fi

echo ""
echo "Testing SNMP (community: public)..."
if snmpwalk -v2c -c public -t 3 "$GATEWAY" 1.3.6.1.2.1.1.5.0 2>/dev/null; then
  echo "✓ SNMP is working"
else
  echo "✗ SNMP not responding — check router SNMP settings"
fi
