"""Finite arithmetic identities for the shared-depth formula, with all signs."""
from fractions import Fraction
from functools import lru_cache
from itertools import combinations, permutations, product
from math import gcd, prod


@lru_cache(None)
def support(n):
    assert n > 0
    factors = set()
    p = 2
    while p * p <= n:
        while n % p == 0:
            factors.add(p)
            n //= p
        p += 1
    if n > 1:
        factors.add(n)
    return frozenset(factors)


def orders(a, b, c):
    for u, minus_v, w in permutations((a, b, -c)):
        v = -minus_v
        assert v - u == w
        yield u, v, w, c, support(a * b * c)


def check(left, right):
    u, v, w, h, q = left
    x, y, z, k, r = right
    delta = u * y - v * x
    common = gcd(u * y, v * x)
    assert common == gcd(u, x) * gcd(v, y)
    assert abs(delta) % (common * gcd(w, z)) == 0
    reduced = Fraction(u * y, v * x)
    m, n = reduced.numerator, reduced.denominator
    final = support(abs(m * n * (m - n)))
    new = support(abs(delta)) - (q | r)
    charged = support(abs(u * v)) | support(abs(x * y)) | new
    assert final ^ charged <= q & r
    assert prod(new) * common * gcd(w, z) <= abs(delta)
    real = min(Fraction(h, abs(u)), Fraction(k, abs(x))) * min(
        Fraction(h, abs(v)), Fraction(k, abs(y)))
    scale = max(abs(u * y), abs(v * x)) * real
    assert h * k <= 4 * scale and scale <= h * k
    return prod(final) <= max(abs(m), n), bool(q & r), bool(new)


if __name__ == "__main__":
    budget = 504
    triples = [(a, c - a, c) for c in range(budget, 1801)
               for a in range(1, c // 2 + 1)
               if gcd(a, c) == 1 and prod(support(a)) * prod(support(c - a)) * prod(support(c)) <= budget]
    pairs = hits = fresh = 0
    for first, second in combinations(triples, 2):
        for left, right in product(orders(*first), orders(*second)):
            hit, overlap, new = check(left, right)
            assert overlap  # two is always shared
            pairs += 1
            hits += hit
            fresh += new
    print(len(triples), "sums,", pairs, "orientations,", hits, "output hits,",
          fresh, "determinants with a new prime")
