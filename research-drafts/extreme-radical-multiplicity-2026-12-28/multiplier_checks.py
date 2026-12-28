"""A complete rectangle of actual ordered inputs at one sharp budget."""
from fractions import Fraction
from itertools import product
from math import gcd


def check():
    b = 5**10000
    budget = 9 * (b * b) // 10
    # The near powers were located with logs. Check everything with integers.
    exponents = [(23205, 9), (23121, 62), (23037, 115),
                 (22953, 168), (22869, 221), (22785, 274)]
    values = []
    for u, v in exponents:
        a = 2**u * 3**v
        assert 0 < b - a < b // 70 and gcd(a, b) == 1
        assert 2 * 30 * (b - a) * b <= budget <= a * a < b * b
        t = Fraction(a, b)
        x, y, z = (1-t)**2, t**2, ((1-t)/t)**2
        assert (x.denominator, y.denominator, z.denominator) == (b*b, b*b, a*a)
        for term, extra, power_part in [(x, 2*b-a, a*b*b*(b-a)),
                                        (y, b+a, a*a*b*b),
                                        (z, 2*a-b, a*a*b*(b-a))]:
            n, d = term.numerator, term.denominator
            # The only primes outside 30 divide (b-a)*extra.
            remainder = n * d * (d - n)
            assert remainder == power_part * (b-a) * extra
            assert extra <= 2*b
        assert x < Fraction(1, 2) < y
        values.append((t, x, y, z))
    assert len({min(w, 1-w) for row in values for w in row[1:3]}) == 12
    cases = 0
    for (t, x, _, z), (s, _, y, _) in product(values, repeat=2):
        multiplier = (s/t)**2
        assert max(multiplier.numerator, multiplier.denominator)**50 < budget
        assert multiplier * x / y == z
        cases += 1
    print(cases, "edges,", len({v[3] for v in values}), "outputs,",
          budget.bit_length(), "budget bits")


if __name__ == "__main__":
    check()
