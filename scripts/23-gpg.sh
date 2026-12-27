#!/usr/bin/env bash
# Encrypt and sign a file with temporary keys
# Tool: gpg | Chapter: 23
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 23 "Encrypt and sign a file with temporary keys"

need gpg gnupg
GNUPGHOME=$(mktemp -d); export GNUPGHOME
trap 'gpgconf --kill all 2>/dev/null; rm -rf "$GNUPGHOME"' EXIT
note "Temporary key ring: your real GPG keys are not touched."
cd "$OUT" || exit 1; rm -f report.txt*; echo "Lab report" > report.txt
show gpg --batch --quiet --passphrase '' --quick-generate-key "Lab Student <student@lab.example>" default default 1d
show gpg --batch --quiet --trust-model always --sign --encrypt --recipient student@lab.example report.txt
show gpg --batch --decrypt report.txt.gpg
