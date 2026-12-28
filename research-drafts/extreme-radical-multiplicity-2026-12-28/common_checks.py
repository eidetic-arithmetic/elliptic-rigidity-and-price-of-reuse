"""Verify the marked pullbacks and local prescriptions in CommonPrimes.md."""
from math import gcd
from sympy import Poly, symbols
from sympy.ntheory.modular import solve_congruence

t = symbols("t")


def boundary(u, v):
    # Return the finite part of the reduced pullback, plus the infinity flag.
    form = Poly(u * v * (v**4 - u**4), t)
    degree = max(Poly(u, t).degree(), Poly(v, t).degree())
    assert Poly(u, t).gcd(Poly(v, t)).degree() == 0
    return form.sqf_part(), int(form.degree() < 6 * degree)


def shared(*boundaries):
    f, infinity = boundaries[0]
    for g, other in boundaries[1:]:
        f, infinity = f.gcd(g), min(infinity, other)
    return f.monic(), infinity


def check():
    for n in range(2, 14):
        u, v = (1-t)**n, (1+t)**n
        a, b = boundary(t**n, 1), boundary(v-u, v+u)
        for f, infinity in (a, b):
            assert f.degree() + infinity == 4*n+2
        assert shared(a, b) == shared(boundary(t, 1))

    a = boundary(t*t+2*t, 1)
    b = boundary(1-t*t-2*t, 1-t*t+2*t)
    assert shared(a, b) == (Poly(t*(t+1)*(t*t+2*t-1), t).monic(), 1)
    path = [boundary(t, t+i) for i in (1, 2, 4)]
    for i in (0, 1):
        assert shared(*path[i:i+2]) == (Poly(t*(t+2**i), t).monic(), 1)
    assert shared(*path) == shared(path[0], path[2]) == (Poly(t, t).monic(), 1)

    for j in range(1, 41):
        a, b = 3**(j-1), 5*11**(j-1)
        assert gcd(2*a, 2*b) == 2
        k, _ = solve_congruence((a, 2*a), (b-2, 2*b))
        for shift, p in [(0, 3), (2, 11)]:
            assert (pow(5, 4*a*b, p**j) + pow(2, int(k)+shift, p**j)) % p**j == 0
    print("12 power pairs, the 3/8 pair, the three-vertex path and 40 CRT lifts")


if __name__ == "__main__":
    check()
