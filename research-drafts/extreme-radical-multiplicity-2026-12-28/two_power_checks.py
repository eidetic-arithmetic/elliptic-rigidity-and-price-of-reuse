"""Exact arithmetic in TwoPowers. The choices here do not test Vojta cutoffs."""
from fractions import Fraction
from itertools import combinations
from math import gcd, prod

from sympy import factorint


def rad(v):
    return prod(factorint(v))


def test_small_powers():
    count = 0
    for b in range(2, 21):
        for a in range(1, b):
            if gcd(a, b) != 1:
                continue
            q0 = rad(a*b*(a+b))
            for n in (3, 5):
                d = a**n+b**n
                assert d % (a+b) == 0
                q1 = rad(a*b*d)
                assert q1*(a+b) <= q0*d
                for m in (2, 3, 4):
                    c = d**m
                    x = a**(n*m)
                    q = rad(x*(c-x)*c)
                    assert gcd(x, c) == 1 and 2*x < c
                    assert q*(d-a**n) <= q1*(c-x)
                    assert q*(a+b)*(d-a**n) <= q0*d*c
                    count += 1
    return count


def test_sharp_cusp():
    count = 0
    for A in range(12, 85, 12):
        for C in range(100*A, 100*A+100):
            if gcd(A, C) != 1:
                continue
            B, z = C-A, A//2
            a = 27*z*z*C
            b = B**3-a
            assert b == (C+z)**2*(C-8*z) and gcd(a, b) == 1 and a < b
            # Use the divisibility upper bound, avoiding factorization of large outputs.
            for n, m in ((3, 2), (5, 7), (11, 3)):
                d = a**n+b**n
                x, c = a**(n*m), d**m
                for M in (1, 2, 3, 19):
                    h = M*C - (A if M == 2 else 0)
                    h_out = M*c - (x if M == 2 else 0)
                    ratio = Fraction(h*c*d, (C+z)*b**n*h_out)
                    assert ratio <= 1-Fraction(A, 4*C)
                    count += 1
    return count


def test_private_primes():
    roots = [(a, b) for b in range(5, 10) for a in range(1, b) if gcd(a, b) == 1]
    seen = fails = 0
    for n in (3, 5, 7, 11):
        supports = [(set(factorint(a)), set(factorint(a**n+b**n))) for a, b in roots]
        for (a, d), (b, e) in combinations(supports, 2):
            seen += 1
            if min(prod(d-b-e), prod(e-a-d))**2 < 5**n:
                fails += 1
    return seen, fails


if __name__ == "__main__":
    print("Two radical inequalities:", test_small_powers())
    print("Cusp margins:", test_sharp_cusp())
    print("Pairs tested, below threshold at small parameters:", test_private_primes())
