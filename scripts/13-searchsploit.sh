#!/usr/bin/env bash
# Search the offline Exploit-DB copy by version
# Tool: searchsploit | Chapter: 13
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 13 "Search the offline Exploit-DB copy by version"

need searchsploit exploitdb
show searchsploit "${@:-vsftpd 2.3.4}"
note "A matching version is a lead, not proof. Check for back-ported patches."
