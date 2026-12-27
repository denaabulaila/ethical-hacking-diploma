#!/usr/bin/env bash
# Host firewall: show rules, or apply a safe baseline
# Tool: ufw | Chapter: 4
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 4 "Host firewall: show rules, or apply a safe baseline"

need ufw
note "Usage: $ME [--apply]   (without --apply nothing is changed)"
if [ "${1:-}" = "--apply" ]; then
  confirm "Deny incoming, allow outgoing, keep SSH (22) open on THIS machine?"
  show as_root ufw default deny incoming
  show as_root ufw default allow outgoing
  show as_root ufw allow 22/tcp
  show as_root ufw enable
fi
show as_root ufw status verbose
note "Undo with: sudo ufw disable"
