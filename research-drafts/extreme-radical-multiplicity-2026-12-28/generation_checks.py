"""Verify the unbounded-depth example at three levels on six actual inputs."""
from itertools import combinations_with_replacement
from math import comb


def check():
    exponents = [(22869, 221), (22785, 274), (22384, 527),
                 (21246, 1245), (17114, 3852), (8029, 9584)]
    previous = set(exponents)
    for k in (1, 2, 4):
        budget = 5**(10000*k)
        values = set()
        for row in combinations_with_replacement(exponents, k):
            i, j = map(sum, zip(*row))
            # Coprime since only 2,3 occur in numerator and only 5 below.
            a = 2**i * 3**j
            assert 0 < 30*(budget-a) <= budget
            values.add((i, j))
        assert len(values) == comb(len(exponents)+k-1, k)
        if k > 1:
            assert values == {(a+c, b+d) for (a, b) in previous for (c, d) in previous}
        print(k, "factors,", len(values), "distinct hits,", budget.bit_length(), "budget bits")
        previous = values


if __name__ == "__main__":
    check()
