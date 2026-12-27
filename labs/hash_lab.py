# Author: Dena Abu Laila - github.com/denaabulaila
import hashlib, os, time

WORDS = ["123456", "qwerty", "letmein", "abc123", "password", "zarqa2026"]

def md5(text):
    return hashlib.md5(text.encode()).hexdigest()

def slow(text, salt):
    return hashlib.pbkdf2_hmac("sha256", text.encode(), salt, 600_000)

target = md5("password")
print("target:", target)
for tries, word in enumerate(WORDS, 1):
    if md5(word) == target:
        print(f"cracked after {tries} tries: {word}")
        break

print("same password, two salts:")
for _ in range(2):
    salt = os.urandom(8)
    print(" ", salt.hex(), slow("password", salt).hex()[:32], "...")

t = time.perf_counter()
for _ in range(100_000):
    hashlib.md5(b"x").digest()
fast_rate = 100_000 / (time.perf_counter() - t)
t = time.perf_counter()
slow("x", b"saltsalt")
slow_rate = 1 / (time.perf_counter() - t)
print(f"MD5: {fast_rate:,.0f} guesses/s   PBKDF2: {slow_rate:,.1f} guesses/s")