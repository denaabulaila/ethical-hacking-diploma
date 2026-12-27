# Author: Dena Abu Laila - github.com/denaabulaila
"""Builds small synthetic captures for Wireshark practice (no traffic is sent)."""
import struct

def mac(t): return bytes.fromhex(t.replace(":", ""))
def ip4(t): return bytes(map(int, t.split(".")))
KALI, META, WIN, GW = ("192.168.56.101", "192.168.56.102", "192.168.56.103", "192.168.56.1")
MAC = {KALI: "08:00:27:aa:00:01", META: "08:00:27:bb:00:02",
       WIN: "08:00:27:cc:00:03", GW: "0a:00:27:00:00:00"}

def checksum(b):
    if len(b) % 2: b += b"\0"
    s = sum(struct.unpack(f">{len(b)//2}H", b))
    while s >> 16: s = (s & 0xffff) + (s >> 16)
    return ~s & 0xffff

def ip(src, dst, proto, body, ident):
    h = struct.pack(">BBHHHBBH4s4s", 0x45, 0, 20 + len(body), ident, 0x4000, 64, proto, 0, ip4(src), ip4(dst))
    h = h[:10] + struct.pack(">H", checksum(h)) + h[12:]
    return mac(MAC[dst]) + mac(MAC[src]) + b"\x08\x00" + h + body

def l4(src, dst, proto, seg, at):
    c = checksum(ip4(src) + ip4(dst) + struct.pack(">BBH", 0, proto, len(seg)) + seg)
    return seg[:at] + struct.pack(">H", c) + seg[at+2:]

def tcp(src, dst, sp, dp, seq, ack, flags, data=b"", ident=1):
    s = struct.pack(">HHIIBBHHH", sp, dp, seq, ack, 0x50, flags, 64240, 0, 0) + data
    return ip(src, dst, 6, l4(src, dst, 6, s, 16), ident)

def udp(src, dst, sp, dp, data, ident=1):
    s = struct.pack(">HHHH", sp, dp, 8 + len(data), 0) + data
    return ip(src, dst, 17, l4(src, dst, 17, s, 6), ident)

def arp(op, smac, sip, tmac, tip, dst):
    return mac(dst) + mac(smac) + b"\x08\x06" + struct.pack(">HHBBH", 1, 0x800, 6, 4, op) + mac(smac) + ip4(sip) + mac(tmac) + ip4(tip)

def save(name, frames, step=0.012):
    with open(name, "wb") as f:
        f.write(struct.pack("<IHHiIII", 0xa1b2c3d4, 2, 4, 0, 0, 65535, 1))
        for i, fr in enumerate(frames):
            t = 1772355600 + i * step
            f.write(struct.pack("<IIII", int(t), int(t % 1 * 1e6), len(fr), len(fr)) + fr)
    print(name, len(frames), "frames")

S, A, P, R, F = 2, 16, 8, 4, 1
# 1) SYN scan
fr = []
for i, p in enumerate([21, 22, 23, 25, 53, 80, 110, 111, 139, 143, 443, 445, 993, 3306, 8080]):
    seq = 1000 + i
    fr.append(tcp(KALI, META, 51000, p, seq, 0, S))
    if p in (21, 22, 23, 25, 53, 80, 111, 139, 445, 3306):
        fr += [tcp(META, KALI, p, 51000, 5000, seq + 1, S | A), tcp(KALI, META, 51000, p, seq + 1, 0, R)]
    else:
        fr.append(tcp(META, KALI, p, 51000, 0, seq + 1, R | A))
save("syn_scan.pcap", fr)
# 2) ARP spoofing
bc, z = "ff:ff:ff:ff:ff:ff", "00:00:00:00:00:00"
fr = [arp(1, MAC[WIN], WIN, z, GW, bc), arp(2, MAC[GW], GW, MAC[WIN], WIN, MAC[WIN])]
for _ in range(5):
    fr += [arp(2, MAC[KALI], GW, MAC[WIN], WIN, MAC[WIN]), arp(2, MAC[KALI], WIN, MAC[GW], GW, MAC[GW])]
save("arp_spoof.pcap", fr, 1.0)
# 3) DNS + cleartext HTTP login
def dns(name, answer=None):
    q = b"".join(bytes([len(x)]) + x.encode() for x in name.split(".")) + b"\0" + struct.pack(">HH", 1, 1)
    h = struct.pack(">HHHHHH", 0x1a2b, 0x8180 if answer else 0x0100, 1, 1 if answer else 0, 0, 0)
    return h + q + (b"\xc0\x0c" + struct.pack(">HHIH", 1, 1, 300, 4) + ip4(answer) if answer else b"")
form = b"username=student&password=Lab-Only-123"
req = b"POST /login HTTP/1.1\r\nHost: portal.lab\r\nContent-Type: application/x-www-form-urlencoded\r\nContent-Length: %d\r\n\r\n%s" % (len(form), form)
res = b"HTTP/1.1 302 Found\r\nLocation: /home\r\nContent-Length: 0\r\n\r\n"
c, s = 52000, 80
fr = [udp(WIN, GW, 53211, 53, dns("portal.lab")), udp(GW, WIN, 53, 53211, dns("portal.lab", META)),
      tcp(WIN, META, c, s, 100, 0, S), tcp(META, WIN, s, c, 900, 101, S | A), tcp(WIN, META, c, s, 101, 901, A),
      tcp(WIN, META, c, s, 101, 901, P | A, req), tcp(META, WIN, s, c, 901, 101 + len(req), P | A, res),
      tcp(WIN, META, c, s, 101 + len(req), 901 + len(res), F | A), tcp(META, WIN, s, c, 901 + len(res), 102 + len(req), F | A),
      tcp(WIN, META, c, s, 102 + len(req), 902 + len(res), A)]
save("http_login.pcap", fr)