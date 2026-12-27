#!/usr/bin/env bash
# Read a capture with Ettercap (offline)
# Tool: ettercap | Chapter: 16
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 16 "Read a capture with Ettercap (offline)"

need ettercap ettercap-graphical
note "This script reads a file. It does not touch the network."
show ettercap -T -q -r "$LABS/http_login.pcap" </dev/null
note "Some versions print \"Aborted\" while closing. The result above is still complete."
note "The live exercise (chapter 16) is done by hand, only on your isolated host-only network."
