#!/usr/bin/env bash
# Send one program through a proxy chain
# Tool: proxychains4 | Chapter: 28
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 28 "Send one program through a proxy chain"

need proxychains4; need curl
C="$OUT/proxychains.conf"
printf 'strict_chain\nproxy_dns\ntcp_read_time_out 15000\ntcp_connect_time_out 8000\n[ProxyList]\nsocks5 127.0.0.1 9050\n' > "$C"
(exec 3<>/dev/tcp/127.0.0.1/9050) 2>/dev/null || die "Nothing listens on port 9050. Run 28-tor.sh first."
note "Private configuration: $C   (/etc/proxychains4.conf is not changed)"
show proxychains4 -f "$C" curl -s -m 60 https://check.torproject.org/api/ip
echo; note "Only TCP is chained: no ping, no UDP, no SYN scan."
