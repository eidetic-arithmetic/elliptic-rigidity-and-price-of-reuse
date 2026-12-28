"""Exact algebra for the cubic cover and Sharp's operation, plus finite tests."""
from fractions import Fraction
from math import gcd
from sympy import cancel, diff, symbols


def sharp(x):
    return x*(2-x)**3 / ((1-x)*(1+x)**3)


def check():
    x = symbols("x")
    v = 2*x-1
    cube = v**2-1
    # All first coordinates are recorded relative to the initial u.
    # The affine addition law with (0,1) gives the order-three translation.
    translation = (v-1)**2/cube-1
    shifted = -(v-1)*translation/2
    assert cancel(shifted-(x-1)/x) == 0
    assert cancel(shifted.subs(x, shifted.subs(x, shifted))-x) == 0
    double = 9*cube/(4*v**2)-2
    doubled_v = 3*cube*(1-double)/(2*v)-v
    assert cancel(doubled_v**2-1-cube*double**3) == 0
    doubled_x = (1+doubled_v)/2
    assert cancel(shifted.subs(x, doubled_x)-sharp(x)) == 0
    for f, multiple in [(1-x, -1), (1/x, -1), (shifted, 1),
                        (sharp(x), 8), (doubled_x, 8)]:
        assert cancel(diff(f, x)**3*x**2*(1-x)**2 -
                      multiple*f**2*(1-f)**2) == 0
    count = 0
    for c in range(3, 151):
        for a in range(1, (c+1)//2):
            if gcd(a, c) != 1:
                continue
            t = Fraction(a, c)
            for _ in range(3):
                s = sharp(t)
                assert 0 < s < 1
                # Ratio of the two radicands is a rational cube.
                root = (2-t)*(1-2*t) / ((1-t)*(1+t)**2)
                assert s*(1-s) == root**3*t*(1-t)
                t = min(s, 1-s)
                count += 1
    print(f"Translation, doubling, five differential identities, {count} cube ratios")


if __name__ == "__main__":
    check()
