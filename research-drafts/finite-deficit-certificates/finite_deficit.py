"""Exact dyadic certificates. A sample pair (a,b) denotes a + b log 2."""
from fractions import Fraction as Q
from itertools import combinations_with_replacement


def sample(exponents, i):
    a, b = Q(0), 0
    for e in exponents:
        if i+e > 0:
            a += 1
            b += i+e
        else:
            a += Q(2)**(i+e)
    return a, b


def fit(i, values):
    (a, b), (c, d) = values[:2]
    m = d-b
    s = (c-a)/Q(2)**i
    v = b-m*i
    if all((m+s*Q(2)**j, v+m*j) == y for j,y in enumerate(values, i)):
        return m,s,v


def recover(cuts):
    assert cuts[0][0] == cuts[-1][1] == 0
    result = []
    for (a,b,c),(d,e,f) in zip(cuts,cuts[1:]):
        m = d-a
        if m:
            if ((b-e)/m)**m != Q(2)**(f-c):
                return None
            result.extend([(b-e)/m]*m)
    return sorted(result)


def test():
    count = 0
    for size in range(5):
        for exps in combinations_with_replacement(range(-6,7,3),size):
            cuts = []
            samples = [sample(exps,i) for i in range(-10,11)]
            for i in range(-10,8):
                fit_row = fit(i,samples[i+10:i+14])
                assert (fit_row is None) == any(i < -e < i+3 for e in exps)
                if fit_row is not None:
                    cuts.append(fit_row)
            assert recover(cuts) == [Q(2)**e for e in exps]
            assert (recover([cuts[0],cuts[-1]]) is None) == (len(set(exps))>1)
            count += 1
    print(count, "exact dyadic inversions")


if __name__ == "__main__":
    test()
