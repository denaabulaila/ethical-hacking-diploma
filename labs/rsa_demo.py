# Author: Dena Abu Laila - github.com/denaabulaila
from math import gcd

p, q = 61, 53
n, phi = p * q, (p - 1) * (q - 1)
e = 17
assert gcd(e, phi) == 1
d = pow(e, -1, phi)
print(f"n={n} phi={phi} public=({e},{n}) private=({d},{n})")

m = 65
c = pow(m, e, n)
print(f"message={m} -> cipher={c} -> decrypted={pow(c, d, n)}")

s = pow(m, d, n)
print(f"signature={s} valid={pow(s, e, n) == m}")