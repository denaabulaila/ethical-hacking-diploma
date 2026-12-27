# Author: Dena Abu Laila - github.com/denaabulaila
"""Builds wifi_attacks.pcap: a synthetic 802.11 capture for Wireshark practice.
Nothing is transmitted. All names, addresses and the passphrase are made up."""
import hashlib, hmac, random, struct

random.seed(17)
SSID, PASSPHRASE = b"Lab-WiFi", b"labpass2026"
AP, STA, TWIN = "02:00:00:00:00:01", "02:00:00:00:00:10", "02:00:00:00:00:99"
FLOODER, BCAST = "02:00:00:00:00:66", "ff:ff:ff:ff:ff:ff"
FREQ = {6: 2437, 11: 2462}
frames, seq = [], 0

def mac(t): return bytes.fromhex(t.replace(":", ""))
def rnd(n): return bytes(random.randrange(256) for _ in range(n))

def radiotap(ch, dbm):          # flags, channel, antenna signal
    return struct.pack("<BBHIBxHHb", 0, 0, 15, 0x2A, 0, FREQ[ch], 0x00A0, dbm)

def add(t, fc, a1, a2, a3, body, ch=6, dbm=-55):
    global seq
    seq = (seq + 1) % 4096
    hdr = struct.pack("<HH", fc, 0) + mac(a1) + mac(a2) + mac(a3) + struct.pack("<H", seq << 4)
    frames.append((t, radiotap(ch, dbm) + hdr + body))

def ie(n, data): return bytes([n, len(data)]) + data
RATES = ie(1, bytes([0x82, 0x84, 0x8B, 0x96, 12, 24, 48, 108]))
RSN = ie(48, bytes.fromhex("0100000fac040100000fac040100000fac020000"))

def beacon(t, ssid, bssid, ch=6, dbm=-55, secure=True):
    body = struct.pack("<QHH", int(t * 1e6), 100, 0x0411 if secure else 0x0401)
    body += ie(0, ssid) + RATES + ie(3, bytes([ch])) + (RSN if secure else b"")
    add(t, 0x0080, BCAST, bssid, bssid, body, ch, dbm)

def probe(t, src, dbm): add(t, 0x0040, BCAST, src, BCAST, ie(0, b"") + RATES, dbm=dbm)

# WPA2 four-way handshake with a correct MIC
pmk = hashlib.pbkdf2_hmac("sha1", PASSPHRASE, SSID, 4096, 32)
anonce, snonce = rnd(32), rnd(32)
macs, nonces = sorted([mac(AP), mac(STA)]), sorted([anonce, snonce])
kck = hmac.new(pmk, b"Pairwise key expansion\0" + b"".join(macs + nonces) + b"\0", "sha1").digest()[:16]

def eapol(info, keylen, replay, nonce, data=b"", sign=True):
    head = b"\x02\x03" + struct.pack(">H", 95 + len(data))
    head += b"\x02" + struct.pack(">HHQ", info, keylen, replay) + nonce + bytes(32)
    tail = struct.pack(">H", len(data)) + data
    mic = hmac.new(kck, head + bytes(16) + tail, "sha1").digest()[:16] if sign else bytes(16)
    return bytes.fromhex("aaaa03000000888e") + head + mic + tail

def from_ap(t, p): add(t, 0x0208, STA, AP, AP, p)
def to_ap(t, p): add(t, 0x0108, AP, STA, AP, p, dbm=-48)

for i in range(300): beacon(i * 0.1024, SSID, AP)                 # normal access point
for i in range(3): probe(2 + i * 0.05, STA, -48)                  # normal client scan
add(3.00, 0x00B0, AP, STA, AP, struct.pack("<HHH", 0, 1, 0), dbm=-48)
add(3.01, 0x00B0, STA, AP, AP, struct.pack("<HHH", 0, 2, 0))
add(3.02, 0x0000, AP, STA, AP, struct.pack("<HH", 0x0411, 10) + ie(0, SSID) + RATES + RSN, dbm=-48)
add(3.03, 0x0010, STA, AP, AP, struct.pack("<HHH", 0x0411, 0, 0xC001) + RATES)
from_ap(3.05, eapol(0x008A, 16, 1, anonce, sign=False))
to_ap(3.06, eapol(0x010A, 0, 1, snonce, RSN))
from_ap(3.07, eapol(0x13CA, 16, 2, anonce, rnd(56)))
to_ap(3.08, eapol(0x030A, 0, 2, bytes(32)))
for i in range(120):                                              # beacon spam, 2 seconds
    fake = ":".join("%02x" % b for b in b"\x02" + rnd(5))
    beacon(10 + i / 60, b"Free_WiFi_%04d" % (1000 + 37 * i), fake, dbm=-35, secure=False)
for i in range(150): probe(15 + i / 150, FLOODER, -33)            # probe request flood, 1 second
for i in range(95): beacon(20.03 + i * 0.1024, SSID, TWIN, 11, -30, False)          # evil twin
for i in range(64): add(22 + i / 32, 0x00C0, BCAST, AP, AP, struct.pack("<H", 7), dbm=-33)  # forged deauth

frames.sort(key=lambda f: f[0])
with open("wifi_attacks.pcap", "wb") as f:
    f.write(struct.pack("<IHHiIII", 0xA1B2C3D4, 2, 4, 0, 0, 65535, 127))
    for t, fr in frames:
        us = round((1772355600 + t) * 10**6)
        f.write(struct.pack("<IIII", us // 10**6, us % 10**6, len(fr), len(fr)) + fr)
print("wifi_attacks.pcap", len(frames), "frames")
