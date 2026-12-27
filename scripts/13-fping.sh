#!/usr/bin/env bash
# Find live hosts in the lab network
# Tool: fping | Chapter: 13
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 13 "Find live hosts in the lab network"

need fping
T="${1:-127.0.0.0/29}"; lab_only "$T"
show fping -a -g -s "$T"
note "Lab network example: $ME 192.168.56.0/24"
