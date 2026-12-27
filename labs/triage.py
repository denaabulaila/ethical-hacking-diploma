# Author: Dena Abu Laila - github.com/denaabulaila
import hashlib, math, re, sys
from collections import Counter

RULES = {
    "url": rb"https?://[\w./:-]+",
    "ip": rb"\b(?:\d{1,3}\.){3}\d{1,3}\b",
    "registry": rb"HK(?:CU|LM|EY_\w+)\\[\w\\ ]+",
    "api": rb"VirtualProtect|VirtualAlloc|CreateRemoteThread|WriteProcessMemory",
    "command": rb"powershell[^\x00]{0,40}|cmd\.exe[^\x00]{0,30}",
}

def entropy(data):
    return -sum(c / len(data) * math.log2(c / len(data)) for c in Counter(data).values())

data = open(sys.argv[1], "rb").read()
print("size   :", len(data), "bytes")
print("magic  :", data[:2], "(PE)" if data[:2] == b"MZ" else "")
print("md5    :", hashlib.md5(data).hexdigest())
print("sha256 :", hashlib.sha256(data).hexdigest())
print(f"entropy: {entropy(data):.2f} / 8")
for name, pattern in RULES.items():
    for hit in sorted(set(re.findall(pattern, data))):
        print(f"{name:<9}: {hit.decode(errors='replace')}")