"""Exact finite checks for the four-square example. Python 3.9 or later.

Companion to the note by Wojciech Piotrowicz, dj Vojtex, Poland.
This file verifies residue arguments and point counts. It does not implement
Mordell-Weil, the 2-descent theorem or injectivity of good reduction.
"""
from itertools import product
from math import gcd, isqrt

if not __debug__:
    raise RuntimeError("Run without -O")


def kernel(n):
    """Signed squarefree part of a nonzero integer."""
    assert n
    sign = -1 if n < 0 else 1
    n = abs(n)
    for i in range(2, isqrt(n) + 1):
        while n % (i*i) == 0:
            n //= i*i
    return sign*n


def pairs(modulus):
    return [(u, v) for u, v in product(range(modulus), repeat=2)
            if gcd(u, v, modulus) == 1]


def allowed(d, m):
    squares_d = {d*w*w % m for w in range(m)}
    return [(u, v) for u, v in pairs(m)
            if (u*u-v*v) % m in squares_d and (u*u-64*v*v) % m in squares_d]


def main():
    squares3 = {i*i % 3 for i in range(3)}
    assert len(pairs(3)) == 8
    for u, v in pairs(3):
        value = (2*u*u-v*v)*(u*u-32*v*v)
        assert value % 3 == (-(u*u+v*v)**2) % 3
        assert value % 3 not in squares3
    print("First class 2 excluded modulo 3 for all 8 primitive pairs.")
    ds = {kernel(sign*d) for d in range(1, 64) if 63%d == 0 for sign in (-1, 1)}
    assert ds == {-21, -7, -3, -1, 1, 3, 7, 21}
    kept = {d for d in ds if allowed(d, 16)}
    from_torsion = {1, kernel(-1), kernel((1-0)*(1-64)), kernel(64-1)}
    assert kept == from_torsion == {-7, -1, 1, 7}
    assert kept < {d for d in ds if allowed(d, 8)}
    print("Second classes modulo 16:", sorted(kept))
    for p in (5, 11):
        assert (2*63*64) % p
        points = [(x, y) for x, y in product(range(p), repeat=2)
                  if (y*y-x*(x-1)*(x-64)) % p == 0]
        print("p =", p, "affine points", points, "plus infinity")
        assert 1 + len(points) == 8
    for t in (1, -1, 8, -8):
        classes = {kernel(t+x**3) for x in (-2, -1, 1, 2) if t+x**3}
        assert len(classes) > 1
    print("All four boundary values excluded.")


if __name__ == "__main__":
    main()
