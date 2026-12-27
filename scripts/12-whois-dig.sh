#!/usr/bin/env bash
# Domain registration and DNS records (passive)
# Tool: whois dig | Chapter: 12
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 12 "Domain registration and DNS records (passive)"

need whois whois; need dig bind9-dnsutils
D="${1:-example.com}"; valid_domain "$D"
note "Domain: $D   (change it: $ME your-domain.tld)"
show whois "$D" | head -n 30
for type in A AAAA MX NS TXT; do show dig +short "$D" "$type"; done
note "SPF is in the TXT answer. DMARC is here:"
show dig +short "_dmarc.$D" TXT
