"""Exact rational check that ker A + ker B contains no sign vector.

Standard library only. Usage: python3 code/kernel_sum_exact.py [path/to/seed-pair-8-19.json]

A second method, independent of the modular certificate in seed_pair_check.py.
The orthogonal complement of ker A + ker B is the intersection E of the row spaces of
A and B. A vector lies in ker A + ker B exactly when it is orthogonal to E. We compute
a basis W of E consisting of integer vectors (spanning E over Q,
not necessarily a basis of the lattice of integer vectors in E) by exact rational elimination and then test every sign vector
x of length 32 for Wx = 0 by meet in the middle over the two halves of the coordinates.
"""
import sys

if not __debug__:
    sys.exit("Run without -O: these checks use assert statements.")

import json
import os
import sys
from fractions import Fraction
from math import gcd

N = 32


def entry(mask, j):
    return 1 - 2 * ((mask >> j) & 1)


def nullspace(M):
    """Basis of {y : M y = 0} over Q, for a list of rows M."""
    rows = [[Fraction(x) for x in r] for r in M]
    ncols = len(rows[0])
    pivots = []
    r = 0
    for c in range(ncols):
        piv = next((i for i in range(r, len(rows)) if rows[i][c] != 0), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        inv = 1 / rows[r][c]
        rows[r] = [x * inv for x in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c] != 0:
                f = rows[i][c]
                rows[i] = [x - f * y for x, y in zip(rows[i], rows[r])]
        pivots.append(c)
        r += 1
    free = [c for c in range(ncols) if c not in pivots]
    basis = []
    for fcol in free:
        y = [Fraction(0)] * ncols
        y[fcol] = Fraction(1)
        for i, pc in enumerate(pivots):
            y[pc] = -rows[i][fcol]
        basis.append(y)
    return basis


def integral(v):
    den = 1
    for x in v:
        den = den * x.denominator // gcd(den, x.denominator)
    w = [int(x * den) for x in v]
    g = 0
    for x in w:
        g = gcd(g, abs(x))
    return [x // g for x in w] if g else w


def half_sums(W, cols):
    sums = {tuple(0 for _ in W)}
    for j in cols:
        col = [w[j] for w in W]
        sums = {tuple(s + c for s, c in zip(t, col)) for t in sums} | {tuple(s - c for s, c in zip(t, col)) for t in sums}
    return sums


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    path = sys.argv[1] if len(sys.argv) > 1 else os.path.join(here, "data", "seed-pair-8-19.json")
    data = json.load(open(path))
    A, B = data["A"], data["B"]
    a = [[entry(r, j) for j in range(N)] for r in A]
    b = [[entry(r, j) for j in range(N)] for r in B]
    for rows, name in ((a, "A"), (b, "B")):
        for i in range(len(rows)):
            for k in range(i + 1):
                s = sum(x * y for x, y in zip(rows[i], rows[k]))
                assert s == (N if i == k else 0), (name, i, k, s)
    print(f"A ({len(a)} rows) and B ({len(b)} rows) have mutually orthogonal sign rows")
    # Solutions of A^T y_A - B^T y_B = 0 give the intersection of the row spaces.
    M = [[a[i][j] for i in range(len(a))] + [-b[i][j] for i in range(len(b))] for j in range(N)]
    sols = nullspace(M)
    E = [integral([sum(y[i] * a[i][j] for i in range(len(a))) for j in range(N)]) for y in sols]
    # Check independence of E and that each vector is in both row spaces (by construction).
    rankE = len(E) - len(nullspace([[E[i][j] for i in range(len(E))] for j in range(N)]))
    assert rankE == len(E)
    print(f"intersection of the two row spaces has dimension {len(E)}")
    lo = half_sums(E, range(N // 2))
    hi = half_sums(E, range(N // 2, N))
    neg_hi = {tuple(-x for x in t) for t in hi}
    assert lo.isdisjoint(neg_hi)
    print("no sign vector is orthogonal to the intersection, so ker A + ker B contains no sign vector")
    # Control: dropping one row of B shrinks ker B's complement and admits that row's own sign vector.
    b2 = b[1:]
    M2 = [[a[i][j] for i in range(len(a))] + [-b2[i][j] for i in range(len(b2))] for j in range(N)]
    E2 = [integral([sum(y[i] * a[i][j] for i in range(len(a))) for j in range(N)]) for y in nullspace(M2)]
    if E2:
        lo2 = half_sums(E2, range(N // 2))
        hi2 = {tuple(-x for x in t) for t in half_sums(E2, range(N // 2, N))}
        assert not lo2.isdisjoint(hi2)
    print("control passed: after deleting a row of B a sign vector appears in the kernel sum")
    print("exact kernel-sum check PASSED")


if __name__ == "__main__":
    main()
