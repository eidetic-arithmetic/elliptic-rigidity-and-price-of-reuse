"""Finite checks for mean distance, order mass, decision trees and the quartic count."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations
from math import cosh, gcd, lcm, log, prod

from quartic_count import admissible, count


def factors(n):
    d, p = {}, 2
    while p*p <= n:
        while n % p == 0:
            d[p] = d.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        d[n] = 1
    return d


def quartics():
    rows = []
    for s in range(3, 102, 2):
        for r in range(1, s, 2):
            if gcd(r, s) != 1:
                continue
            q = prod(factors(r*s*(s**4-r**4)))
            end = ((s+r)//2)**4
            if q <= end:
                rows.append((r, s, q, end))
    assert rows == list(admissible(101))
    cuts = {y for r, s, q, end in rows for y in (q-1, q, end, end+1)}
    expected = {y: len({q for r, s, q, end in rows if q <= y <= end}) for y in cuts}
    assert count(101, cuts)[-1] == expected
    assert count(1001, [210])[:4] == (191, 191, 68655614790, 28)
    return len(cuts)


def mean_distance():
    # Independent draws, for every subset of this list including singletons.
    grid = (-4, -2, -1, -0.25, 0, 0.5, 0.75, 2, 3.5)
    total = 0
    for size in range(1, len(grid)+1):
        for sample in combinations(grid, size):
            g = sum(abs(x-y) for x in sample for y in sample) / size**2
            potential = sum(2*log(2*cosh(x/2)) for x in sample)/size
            assert g <= 2*potential-2+1e-12
            # Integer entropy after adding uniform noise of length one.
            assert log(size) <= 2+log((4*g+1/3)/2)+1e-12
            total += 1
    return total


def order_mass():
    total = 0
    for n in range(1, 241):
        orders = Counter(n//gcd(i, n) for i in range(n))
        for k in range(2, 11):
            d = lcm(*range(1, k+1))
            found = Fraction(sum(v for u, v in orders.items() if u % d == 0), n)
            expected = 0
            if n % d == 0:
                extra = factors(n//d)
                expected = prod(1-Fraction(1, p**(1+extra.get(p, 0))) for p in factors(d))
            assert found == expected
            total += 1
    return total


def transcript(a, b, n):
    # Prime powers taken from the repeated part, with the stopping rule in Records.
    target = b*min(a, b-a)
    fac = factors(a*b*(b**n-a**n))
    if prod(fac) > b**n:
        return None
    primes = [p for p in fac if fac[p] >= 2]
    large = [p for p in primes if p > target]
    if large:
        primes = [large[0]]
    m, answers = 1, {}
    for p in primes:
        q = 1
        for _ in range(fac[p]):
            q *= p
            m *= p
            if m >= target:
                break
        assert p > target or m <= target**2
        if b % p == 0:
            assert b % q == 0
            direction = -1
        else:
            direction = (a*pow(b, -1, q)) % q
            assert direction == 0 or pow(direction, n, q) == 1
        answers[p] = (q, direction)
        if m >= target:
            break
    assert 2*m >= target
    return m, answers


def records():
    groups = defaultdict(list)
    for b in range(2, 84):
        for a in range(1, b):
            if gcd(a, b) != 1:
                continue
            rec = transcript(a, b, 4)
            if rec:
                m, ans = rec
                groups[tuple(sorted(ans.items()))].append((a, b, m))
    for rows in groups.values():
        for (a, b, m), (c, d, n) in combinations(rows, 2):
            assert m == n and (a*d-b*c) % m == 0
    return sum(map(len, groups.values()))


if __name__ == "__main__":
    print(f"{quartics()} budget checks, {mean_distance()} finite laws,"
          f" {order_mass()} order fractions, {records()} transcripts")
