#!/usr/bin/env bash
# Identify the technologies of the local training site
# Tool: whatweb | Chapter: 12
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 12 "Identify the technologies of the local training site"

need whatweb
start_site
show whatweb -v "$SITE/login"
note "Which header or tag revealed each technology?"
