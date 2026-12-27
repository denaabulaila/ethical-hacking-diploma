# Author: Dena Abu Laila - github.com/denaabulaila
def shift_char(ch, n):
    if not (ch.isascii() and ch.isalpha()):
        return ch
    base = ord("A") if ch.isupper() else ord("a")
    return chr((ord(ch) - base + n) % 26 + base)

def caesar(text, n):
    return "".join(shift_char(ch, n) for ch in text)

def vigenere(text, key, sign=1):
    out, i = [], 0
    for ch in text:
        if ch.isascii() and ch.isalpha():
            out.append(shift_char(ch, sign * (ord(key[i % len(key)].upper()) - 65)))
            i += 1
        else:
            out.append(ch)
    return "".join(out)

if __name__ == "__main__":
    secret = caesar("Hello World", 3)
    print("Caesar   :", secret, "->", caesar(secret, -3))
    v = vigenere("Hello World", "SECRET")
    print("Vigenere :", v, "->", vigenere(v, "SECRET", -1))
    print("Brute force on Caesar:")
    for n in range(1, 5):
        print(f"  key={n}: {caesar(secret, -n)}")