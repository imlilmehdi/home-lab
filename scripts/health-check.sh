#!/usr/bin/env bash
# Read-only lab health snapshot. Safe to run; changes nothing.
set -u
echo "== Host =="; hostname; uptime
echo "== Disk =="; df -h / | tail -1
echo "== Memory =="; free -h | head -2
echo "== Listening services =="; ss -tuln | head -20
echo "== Failed units =="; systemctl --failed --no-pager 2>/dev/null | head -10 || true
