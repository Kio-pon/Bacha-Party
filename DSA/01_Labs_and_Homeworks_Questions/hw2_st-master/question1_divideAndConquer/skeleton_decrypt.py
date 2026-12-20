def reverse_karatsuba(d, l=0) -> tuple:
    if isinstance(d, list):
        a, _, c = d
        a = reverse_karatsuba(a, l) if isinstance(a, list) else a
        c = reverse_karatsuba(c, l) if isinstance(c, list) else c
        
        if isinstance(a, tuple) and isinstance(c, tuple):
            return (m(c[0], a[0]), m(c[1], a[1]), g(a[2], c[2]) * (10 ** (l + 1)))

def m(x, y):
    return int(f"{x}{y}")

def g(a, b):
    return max(a, b)

def main(f) -> list[tuple[int, int]]:
    r = []
    with open(f, 'r') as i:
        n = int(i.readline().strip())
        for _ in range(n):
            x, y, z = reverse_karatsuba(eval(i.readline().strip()), 0)
            r.append(((x, y, z), x * y * z))
    return r

main("input_decrypt.txt")
