"""Check the four primitive sums and finite support counts in Circuits.md."""
from collections import Counter
from itertools import product
from math import gcd, prod

from sympy import factorint


def check_rectangle():
    t = 2**100
    budget = t*t//4
    terms = [t-1, t+1, t//2-1, t//2+1]
    factors = {v: factorint(v) for v in terms}
    factors[t] = {2: 100}
    factors[t//2] = {2: 99}
    factors[t-2] = {2: 1, **factors[t//2-1]}
    factors[t+2] = {2: 1, **factors[t//2+1]}
    for v, f in factors.items():
        assert prod(int(p)**k for p, k in f.items()) == v

    a, b, d, e = (prod(factors[v]) for v in terms)
    radicals = [2*a*b, 2*a*d, 2*b*e, 2*d*e]
    assert len(set(radicals)) == 4
    assert radicals[0]*radicals[3] == radicals[1]*radicals[2]
    for n, q in zip([t, t-1, t+1, t//2], radicals):
        g = 4 if n % 2 else 1
        u, v, w = 4*n//g, (n-1)**2//g, (n+1)**2//g
        assert u+v == w and gcd(u, v) == 1 and q <= budget <= w
        supports = [set(factors[n]), set(factors[n-1]), set(factors[n+1])]
        if g == 4:
            for s, y in zip(supports[1:], [n-1, n+1]):
                if factors[y][2] == 1:
                    s.remove(2)
        else:
            supports[0].add(2)
        assert prod(set.union(*supports)) == q
        assert min(prod(supports[i-1] | supports[i]) for i in range(3)) > t//100
    print("Four distinct radicals at Y = 2^198, all 12 pair radicals > 2^100/100")


def small_populations():
    limit = 5000
    rad = [1]*(limit+1)
    for p in range(2, limit+1):
        if rad[p] == 1:
            for v in range(p, limit+1, p):
                rad[v] *= p
    candidates = []
    for c in range(2, limit+1):
        for a in range(1, c//2+1):
            q = rad[a]*rad[c-a]*rad[c]
            if q <= c and gcd(a, c) == 1:
                candidates.append((q, c))
    total = 0
    for y in range(2, limit+1):
        pool = {q for q, c in candidates if q <= y <= c}
        multiplicities = Counter(a*b for a, b in product(pool, repeat=2))
        n = len(pool)
        excess = sum(v*v for v in multiplicities.values()) - (2*n*n-n)
        assert excess >= 0 and excess % 8 == 0
        total += excess//8
    print(f"{limit-1} budgets through height {limit}, {total} unordered rectangle incidences")


if __name__ == "__main__":
    check_rectangle()
    small_populations()
