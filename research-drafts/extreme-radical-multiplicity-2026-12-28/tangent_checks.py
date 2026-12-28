"""Exact tangent lattice and differential tests. Run from the repository root."""
from math import gcd
from sympy import Matrix, Poly, cancel, expand, symbols


def check(limit=500):
    x, z = symbols("x z")
    dz = z * (2*x - 1) / (3*x*(x - 1))
    assert cancel(1/z - x*dz/z**2 - 1/(3*z) + 1/(3*z*(x - 1))) == 0
    f = x*(2-x)**3 / ((1-x)*(1+x)**3)
    ratio = (2-x)*(1-2*x) / ((1-x)*(1+x)**2)
    assert cancel(f*(1-f) - x*(1-x)*ratio**3) == 0
    # Two outputs with one arbitrary shared constant. Eliminate that constant
    # by a maximal minor, as in TangentPrimes.
    u, v = symbols("u v")
    powers = [(i, j) for i in range(2) for j in range(2)]
    terms = [(x+2)**i * (x-3)**(1-i) * (2*x-1)**j * (x+5)**(1-j)
             for i, j in powers]
    mat = Matrix([[Poly(term, x).nth(d) for term in terms] for d in range(3)])
    assert mat.rank() == 3
    coeffs = [(-1)**k * mat[:, [j for j in range(4) if j != k]].det()
              for k in range(4)]
    relation = expand(sum(c*u**i*v**j for c, (i, j) in zip(coeffs, powers)))
    assert relation != 0
    assert cancel(relation.subs({u: (x+2)/(x-3), v: (2*x-1)/(x+5)})) == 0
    rad = [1] * (limit + 1)
    for prime in range(2, limit + 1):
        if rad[prime] == 1:
            for multiple in range(prime, limit + 1, prime):
                rad[multiple] *= prime
    count = hits = 0
    for c in range(2, limit + 1):
        for a in range(1, c//2 + 1):
            b = c-a
            if gcd(a, b) != 1:
                continue
            i, j, k = rad[a], rad[b], rad[c]
            q = i*j*k
            pc = a*pow(i*j, -1, k) % k
            pa, rem = divmod(pc*i*j+b, j*k)
            assert rem == 0
            pb, rem = divmod(pc*i*j-a, i*k)
            assert rem == 0
            assert gcd(pa, i) == gcd(pb, j) == gcd(pc, k) == 1
            assert pa*k-pc*i == b//j
            assert pc*j-pb*k == a//i
            assert pa*j-pb*i == c//k
            assert pa*(a//i)+pb*(b//j) == pc*(c//k)
            count += 1
            hits += q <= c
    print(count, "primitive sums,", hits, "hits. Differential, cube class and elimination passed.")


if __name__ == "__main__":
    check()
