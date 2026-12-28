"""Numerical and finite checks for §§42.39–42.43. Standard library."""
from itertools import product
from math import gcd, exp, log, pi, sqrt, e, fsum


def entropy(p):
    return fsum(-x*log(x) for x in (p, 1-p) if x > 0)


def objective(r, a):
    return entropy(r*(1-a)) - r*entropy(a) + r*a*a/2


def profile(a):
    return 1/(1+a*(exp(a)-1))


def check_integrals():
    n = 40000
    mass = []
    gain = []
    for i in range(n):
        a = (i+0.5)/n
        t = a*exp(a-a*a/2)
        dt = (1+a-a*a)*t/a/n
        r = profile(a)
        mass.append(r*dt)
        gain.append((objective(r, a)-r*log(t))*dt)
    area = fsum(mass)
    assert abs(area-fsum(gain)) < 0.00002
    cmix = 4*3**0.25*sqrt(area*sqrt(4*pi*e)/e)
    cstar = 4/sqrt(e/sqrt(2*pi*e)*sqrt(1-1.5/pi)/sqrt(pi))
    assert abs(cmix-8.33578008) < 1e-7 and abs(cstar-7.72306917) < 1e-7
    for i in range(1, 101):
        a = i/100
        r = profile(a)
        assert all(objective(r, b/100) >= objective(r, a)-1e-12
                   for b in range(101))
    print("ABC coefficients", cstar, cmix)


def check_ties():
    count = 0
    for masses in product(range(5), repeat=5):
        if not sum(masses):
            continue
        p = [x/sum(masses) for x in masses]
        mean = sum(i*w for i, w in enumerate(p))
        var = sum((i-mean)**2*w for i, w in enumerate(p))
        gap = sum(w*v*abs(i-j) for i, w in enumerate(p) for j, v in enumerate(p))
        assert gap**2 <= (4/3)*var*(1-sum(w**3 for w in p))+1e-12
        count += 1
    print("tie laws", count)


def check_corrections():
    count = 0
    for j in range(3, 17):
        modulus = 2**j
        period = modulus//4
        residues = {}
        x = 1
        for i in range(period):
            residues[x] = i
            x = (5*x) % modulus
        assert len(residues) == period and x == 1
        assert set(residues) | {(7*x) % modulus for x in residues} == set(range(1, modulus, 2))
        # Determine the first nonnegative square covering the two-generator group.
        seen = set()
        powers5, powers13 = [], []
        for i in range(period):
            powers5.append(pow(5, i, modulus))
            powers13.append(pow(13, i, modulus))
            seen.update(x*powers13[-1] % modulus for x in powers5)
            seen.update(x*powers5[-1] % modulus for x in powers13)
            if len(seen) == period:
                break
        assert seen == set(residues)
        count += 2*period
        if j in (8, 12, 16):
            print("modulus, max one-generator exponent, two-generator square radius",
                  modulus, period-1, i)
    print("odd residues", count)


def check_shifts():
    b = 3**8 * 11
    shifts = [17**i * 19**j for i, j in product(range(9), repeat=2)]
    cell = [x for x in shifts if x % 16 == 1]
    correction = next(5**i * 7**j for i, j in product(range(4), range(2))
                      if (5**i * 7**j - b) % 16 == 0)
    assert all((correction*x - b) % 16 == 0 for x in cell)
    primes = [p for p in range(2, 3000)
              if all(p % j for j in range(2, int(sqrt(p))+1))]
    count = 0
    for n in (4, 8, 12, 24):
        values = [abs(b**n - (correction*x)**n) for x in cell]
        for i, x in enumerate(cell):
            for j, y in enumerate(cell[:i]):
                assert (x**n - y**n) % gcd(values[i], values[j]) == 0
                count += 1
        freq = [sum(v % p == 0 for v in values)/len(cell) for p in primes]
        energy = sum(f*f*log(p) for p, f in zip(primes, freq))
        assert energy <= n*log(max(cell)) + log(max(values))/len(cell)
    print("common-divisor identities", count, "frequency bounds", 4)


if __name__ == "__main__":
    check_integrals()
    check_ties()
    check_corrections()
    check_shifts()
