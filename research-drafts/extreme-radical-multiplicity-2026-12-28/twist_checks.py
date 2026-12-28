"""Check the cubic lift, cube classes and cancellation for finite mixed products."""
from fractions import Fraction
from itertools import combinations
from math import gcd, prod

from sympy import factorint


def support(value):
    return set(factorint(abs(value)))


def cube_class(value):
    return prod(p ** (e % 3) for p, e in factorint(abs(value)).items())


def inputs():
    for c in range(13, 100):
        for a in range(6, c // 2 + 1, 6):
            if gcd(a, c) != 1:
                continue
            b = c - a
            u = a * (2 * c - a) ** 3
            w = b * (c + a) ** 3
            assert w - u == c * (c - 2 * a) ** 3
            assert gcd(u, w) == 1
            assert cube_class(u * w * (w - u)) == cube_class(a * b * c)
            x = Fraction(u, w)
            assert (2 * x - 1) ** 2 == 1 - 4 * x * (1 - x)
            yield u, w, cube_class(-4 * a * b * c)


def check():
    points = list(inputs())
    cases = losses = hits = 0
    for (a, c, i), (b, d, j) in combinations(points, 2):
        if i == j:
            continue
        u, w = a * b, c * d
        common = gcd(u, w)
        assert common == gcd(a, d) * gcd(b, c)
        reduced = Fraction(u, w)
        r, s = reduced.numerator, reduced.denominator
        raw = support(u) | support(w) | support(w - u)
        final = support(r) | support(s) | support(s - r)
        assert final <= raw and raw - final <= support(common)
        cases += 1
        losses += bool(raw - final)
        hits += prod(final) <= s
    print(len(points), "inputs,", cases, "distinct-class products,",
          losses, "radical losses,", hits, "sharp hits")


if __name__ == "__main__":
    check()
