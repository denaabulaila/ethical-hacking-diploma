#!/usr/bin/env bash
# List SMB shares of a lab machine
# Tool: smbclient | Chapter: 14
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 14 "List SMB shares of a lab machine"

need smbclient
[ -n "${1:-}" ] || { note "Usage: $ME 192.168.56.102   (Metasploitable 2 in your lab)"; exit 0; }
lab_only "$1"
show smbclient -L "//$1" -N
