# Author: Dena Abu Laila - github.com/denaabulaila
"""Builds syn_flood.pcap for offline analysis. Nothing is sent on the network.
One normal handshake, then 1000 SYN packets in 10 seconds (100 per second)."""
import struct
from ipaddress import ip_address

CLIENT, FLOODER, SERVER = "192.168.56.103", "192.168.56.101", "192.168.56.102"
MAC_A, MAC_B = bytes.fromhex("080027aa0001"), bytes.fromhex("080027bb0002")
SYN, ACK = 0x02, 0x10


def checksum(data):
    if len(data) % 2:
        data += b"\x00"
    total = sum(struct.unpack(f"!{len(data) // 2}H", data))
    while total >> 16:
        total = (total & 0xFFFF) + (total >> 16)
    return ~total & 0xFFFF


def packet(src, dst, sport, dport, seq, ack, flags):
    s, d = ip_address(src).packed, ip_address(dst).packed
    tcp = struct.pack("!HHIIBBHHH", sport, dport, seq, ack, 5 << 4, flags, 512, 0, 0)
    pseudo = s + d + struct.pack("!BBH", 0, 6, len(tcp))
    tcp = tcp[:16] + struct.pack("!H", checksum(pseudo + tcp)) + tcp[18:]
    ip = struct.pack("!BBHHHBBH4s4s", 0x45, 0, 40, seq & 0xFFFF, 0, 64, 6, 0, s, d)
    ip = ip[:10] + struct.pack("!H", checksum(ip)) + ip[12:]
    return MAC_B + MAC_A + b"\x08\x00" + ip + tcp


frames = [
    (0.000, packet(CLIENT, SERVER, 50000, 80, 100, 0, SYN)),
    (0.001, packet(SERVER, CLIENT, 80, 50000, 900, 101, SYN | ACK)),
    (0.002, packet(CLIENT, SERVER, 50000, 80, 101, 901, ACK)),
]
frames += [(5 + i * 0.01, packet(FLOODER, SERVER, 2000 + i, 80, 7000 + i, 0, SYN))
           for i in range(1000)]

with open("syn_flood.pcap", "wb") as f:
    f.write(struct.pack("<IHHiIII", 0xA1B2C3D4, 2, 4, 0, 0, 65535, 1))
    for t, raw in frames:
        sec, usec = 1767000000 + int(t), int(round(t % 1 * 1_000_000))
        f.write(struct.pack("<IIII", sec, usec, len(raw), len(raw)) + raw)
print(len(frames), "packets written to syn_flood.pcap")
