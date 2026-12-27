#!/usr/bin/env bash
# Discover hosts on the isolated lab network
# Tool: bettercap | Chapter: 16
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 16 "Discover hosts on the isolated lab network"

need bettercap
IF="${1:-}"
[ -n "$IF" ] || { note "Usage: $ME eth1   (the host-only interface)"; ip -br addr; exit 0; }
ADDR=$(ip -4 -o addr show dev "$IF" 2>/dev/null | awk '{print $4; exit}')
[ -n "$ADDR" ] || die "Interface $IF has no IPv4 address"
lab_only "$ADDR"
show as_root bettercap -iface "$IF" -eval "net.recon on; net.probe on; sleep 10; net.show; quit"
