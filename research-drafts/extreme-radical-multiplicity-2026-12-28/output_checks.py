"""Exact two-list product example with no repeated cells."""
from itertools import product
from math import gcd, log


def candidates():
    b = 5**10000
    # Only the search uses logs. The budget and order checks are integral.
    for j in range(1, 14000):
        i = int((10000 * log(5) - j * log(3)) / log(2))
        if i <= 0:
            continue
        a = 2**i * 3**j
        if 0 < 200 * (b - a) < b:
            yield i, j, a


def check():
    b = 5**10000
    selected, used = [], set()
    for i, j, a in candidates():
        new = {(i + u, j + v) for u, v, _ in selected} | {(2*i, 2*j)}
        if used.isdisjoint(new):
            assert len(new) == len(selected) + 1
            assert gcd(a, b) == 1 and 2*a > b and 30*(b-a) <= b
            used.update(new)
            selected.append((i, j, a))
        if len(selected) == 12:
            break
    assert len(selected) == 12
    output = set()
    for (_, _, a), (_, _, c) in product(selected[:6], selected[6:]):
        n, d = a*c, b*b
        assert gcd(n, d) == 1 and 2*n > d and 0 < 30*(d-n) <= d
        assert n not in output
        output.add(n)
    print(len(selected), "inputs,", len(output), "outputs,",
          b.bit_length(), "input budget bits,", (b*b).bit_length(), "output budget bits")


if __name__ == "__main__":
    check()
