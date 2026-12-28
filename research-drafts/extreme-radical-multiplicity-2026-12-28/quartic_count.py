"""Exact finite-budget quartic counts with a user-specified denominator cutoff."""
from argparse import ArgumentParser
from array import array
from math import gcd


def radical_table(limit):
    values = array('I' if limit < 2**32 else 'Q', [1]) * (limit + 1)
    for p in range(2, limit+1):
        if values[p] == 1:
            for n in range(p, limit+1, p):
                values[n] *= p
    return values


def admissible(limit):
    """Yield r, s, radical and last allowed budget, including both endpoints."""
    rad = radical_table(limit*limit)
    for s in range(3, limit+1, 2):
        for r in range(1, s, 2):
            if gcd(s, r) != 1:
                continue
            u, v = (s+r)//2, (s-r)//2
            q = rad[r]*rad[s]*rad[u]*rad[v]*rad[(s*s+r*r)//2]
            if q <= u**4:
                yield r, s, q, u**4


def count(limit, budgets):
    # For fixed q the intervals all start at q. Merge before counting.
    ends = {}
    pairs = 0
    for r, s, q, end in admissible(limit):
        pairs += 1
        ends[q] = max(end, ends.get(q, 0))
    events = {}
    for q, end in ends.items():
        events[q] = events.get(q, 0) + 1
        events[end+1] = events.get(end+1, 0) - 1
    live = peak = 0
    first_peak = None
    totals = {}
    for y in sorted(events.keys() | set(budgets)):
        live += events.get(y, 0)
        if live > peak:
            peak, first_peak = live, y
        if y in budgets:
            totals[y] = live
    assert live == 0
    return pairs, len(ends), first_peak, peak, totals


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--limit", type=int, default=1001, help="maximum s, quadratic memory")
    parser.add_argument("budgets", nargs="*", type=int, default=[10**j for j in range(2, 13)])
    args = parser.parse_args()
    if args.limit < 1 or min(args.budgets) < 1:
        parser.error("limit and budgets must be positive")
    pairs, distinct, y0, n0, table = count(args.limit, args.budgets)
    print(f"s <= {args.limit}, {pairs} qualifying pairs, {distinct} distinct radicals across all budgets")
    print(f"peak simultaneous count {n0}, first at {y0}")
    print("budget  distinct")
    for y, n in table.items():
        print(y, n)
