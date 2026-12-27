#!/usr/bin/env bash
# Hash, encrypt, sign and verify a message
# Tool: openssl | Chapter: 23
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 23 "Hash, encrypt, sign and verify a message"

need openssl
cd "$OUT" || exit 1
echo "Hello Zarqa" > msg.txt
show sha256sum msg.txt
note "Encryption (training password: lab-only)"
show openssl enc -aes-256-cbc -pbkdf2 -salt -in msg.txt -out msg.enc -pass pass:lab-only
show openssl enc -d -aes-256-cbc -pbkdf2 -in msg.enc -pass pass:lab-only
note "Digital signature"
( umask 077; openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:3072 -out private.pem 2>/dev/null )
show openssl pkey -in private.pem -pubout -out public.pem
show openssl dgst -sha256 -sign private.pem -out msg.sig msg.txt
show openssl dgst -sha256 -verify public.pem -signature msg.sig msg.txt
echo "changed" >> msg.txt; note "After changing the message (failure is expected):"
show openssl dgst -sha256 -verify public.pem -signature msg.sig msg.txt || true
