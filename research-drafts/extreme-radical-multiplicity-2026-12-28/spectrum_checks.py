"""Small matrix checks for Spectrum.md. Requires NumPy."""
from math import gcd, log
from itertools import product
import numpy as np


def local(p, c, sigma):
    w = np.array([0] + [j * log(p) for j in range(1, 4) for _ in range(c)])
    v = np.exp(-sigma * w / 2)
    k = (1 - 1/p) * np.eye(len(w)) + 1/p
    tilted = k * np.outer(v, v)
    top = np.linalg.eigvalsh(tilted)[-1]
    assert abs(sum(1 / (top * np.exp(w * sigma) - 1 + 1/p)) / p - 1) < 1e-10
    return w, k, top


def check(n, sigma):
    a, b = [local(p, 2 + gcd(n, p-1), sigma) for p in (5, 7)]
    w = np.add.outer(a[0], b[0]).ravel()
    k = np.kron(a[1], b[1])
    v = np.exp(-sigma * w / 2)
    z = a[2] * b[2]
    assert abs(np.linalg.eigvalsh(k * np.outer(v, v))[-1] - z) < 1e-9
    for r in (3, 5, 7):
        mask = w <= r
        assert np.linalg.eigvalsh(k[mask][:, mask])[-1] <= np.exp(sigma*r)*z + 1e-10


if __name__ == "__main__":
    for degree in range(2, 301):
        units = [a for a in range(degree) if gcd(a, degree) == 1]
        assert sum(gcd(a-1, degree) for a in units) == len(units) * sum(
            degree % j == 0 for j in range(1, degree+1))
    for args in product((2, 3, 4, 6), (0.02, 0.2, 0.8)):
        check(*args)
    print("299 class means, 24 eigenvalue equations, 12 tensor norms, 36 cutoffs")
