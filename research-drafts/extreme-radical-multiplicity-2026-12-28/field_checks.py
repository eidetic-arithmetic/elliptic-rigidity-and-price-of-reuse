"""Exact identities for the four points over a quartic parameter."""
from sympy import Poly, cancel, symbols, I

t = symbols("t")
d = -4*t*(1-t**4)
a = t
b = 2*(1-t)/(1+t)**3
c = -1/(1+t*t)**2
e = (1+t*t)/(4*t*(1-t*t))
h = (t**4-6*t*t+1)/(4*t*(1-t*t))
x = t**4
y = ((1-t)/(1+t))**4
z = (2*t/(1+t*t))**2


def degree(value):
    p, q = map(lambda g: Poly(g, t, extension=I), cancel(value).as_numer_denom())
    return max(p.degree(), q.degree())


def check():
    for u, v, radicand in [(a, 2*x-1, d), (b, 2*y-1, d),
                           (c, 2*z-1, d**2), (e, I*h, d)]:
        assert cancel(1+radicand*u**3-v**2) == 0
        assert degree(v) == 4
    for sign, result in [(1, (t*t+1)*(t*t-2*t-1)**3/(t*(t-1)*(t*t+t+2)**3)),
                         (-1, (t-1)*(2*t*t+t+1)**3/((t*t+1)*(t*t+2*t-1)**3))]:
        slope = (sign*(2*y-1)-(2*x-1))/(b-a)  # actual slope times cube root
        u = slope**2/d-a-b
        v = slope*(a-u)-(2*x-1)
        assert cancel((1+v)/2-result) == 0
        assert degree(result) == 8
    assert cancel(-4*x*(1-x)-d*t**3) == 0
    print("Four degree-four lifts and both degree-eight group-law projections")


if __name__ == "__main__":
    check()
