"""Finite-field checks for the determinant implication in MovingGroups.md."""
from itertools import product


def slices(tensor, axis):
    # Rotate the axes so the fixed variable is the first.
    return tuple(tensor[(i >> axis) | ((i << (3-axis)) & 7)] for i in range(8))


def matrix(pencil, x):
    return tuple(x[0]*a + x[1]*b for a, b in zip(pencil[:4], pencil[4:]))


def determinant(m):
    a, b, c, d = m
    return a*d-b*c


def check(p):
    line = [(1, i) for i in range(p)] + [(0, 1)]
    counts = [0, 0, 0]
    regular = 0
    for f in product(range(p), repeat=8):
        if not any(f) or next(x for x in f if x) != 1:
            continue
        pencils = [slices(f, i) for i in range(3)]
        roots = [{x for x in line if determinant(matrix(u, x)) % p == 0}
                 for u in pencils]
        if all(len(r) < len(line) for r in roots):
            assert len(set(map(len, roots))) == 1
            regular += 1
        for x in roots[0]:
            a, b, c, d = matrix(f, x)
            for y, z in product(line, repeat=2):
                if ((a*y[0]+c*y[1])*z[0] + (b*y[0]+d*y[1])*z[1]) % p:
                    continue
                assert y in roots[1] or z in roots[2]
                counts[int(y in roots[1]) + int(z in roots[2])] += 1
    print(f"F_{p}: {regular} with three nonzero determinants, "
          f"{counts[1]} one-partner and {counts[2]} two-partner contacts")


if __name__ == "__main__":
    for prime in (2, 3, 5):
        check(prime)
