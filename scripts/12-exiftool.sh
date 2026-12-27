#!/usr/bin/env bash
# Read and remove hidden file metadata
# Tool: exiftool | Chapter: 12
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 12 "Read and remove hidden file metadata"

need exiftool libimage-exiftool-perl
F="${1:-}"
if [ -z "$F" ]; then
  F="$OUT/photo.png"
  python3 - "$F" <<'PY'
import struct, sys, zlib
def chunk(t, d): return struct.pack(">I", len(d)) + t + d + struct.pack(">I", zlib.crc32(t + d))
open(sys.argv[1], "wb").write(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", 1, 1, 8, 2, 0, 0, 0))
    + chunk(b"IDAT", zlib.compress(b"\0\x20\x40\x80")) + chunk(b"IEND", b""))
PY
  show exiftool -q -overwrite_original -Author="Lab Student" -Comment="Room 12, internal draft" "$F"
fi
[ -f "$F" ] || die "File not found: $F"
show exiftool "$F"
CLEAN="$OUT/clean-$(basename "$F")"; rm -f "$CLEAN"
show exiftool -q -all= -o "$CLEAN" "$F"
note "After cleaning (your original file is unchanged):"
show exiftool "$CLEAN"
