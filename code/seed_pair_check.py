"""Check the width-32 seed pair with deficits 8 and 19.

Standard library only. Usage: python3 code/seed_pair_check.py [path/to/seed-pair-8-19.json]

The data file holds two orthogonal sign arrays A (24 x 32) and B (13 x 32) and two
coefficient lists c, d of length 37. The script checks:

1. the rows of each array are mutually orthogonal sign vectors of length 32;
2. the 37 stacked rows have rank 32 modulo the prime p;
3. each list (a, b) satisfies a^T A + b^T B = 0 modulo p;
4. with u = a^T A modulo p for the two lists, no sign vector x has u1.x = u2.x = 0
   modulo p (meet in the middle over the two halves of the coordinates);
5. every integer from 126 on is 8a + 19b with a, b >= 0.

The paper (Section on other lengths) explains why 2-4 imply that the sum of the real
kernels of A and B contains no sign vector. Step 5 is used for the slot count.
"""
import sys

if not __debug__:
    sys.exit("Run without -O: these checks use assert statements.")

import json
import os
import sys

N = 32


def entry(mask, j):
    return 1 - 2 * ((mask >> j) & 1)


def check_orthogonal(rows, name):
    for r in rows:
        assert isinstance(r, int) and 0 <= r < 2 ** N, name
    for i in range(len(rows)):
        for k in range(i + 1):
            s = sum(entry(rows[i], j) * entry(rows[k], j) for j in range(N))
            assert s == (N if i == k else 0), (name, i, k, s)
    print(f"{name}: {len(rows)} mutually orthogonal sign rows of length {N}, deficit {N - len(rows)}")


def is_prime(p):
    return p > 1 and all(p % q for q in range(2, int(p ** 0.5) + 1))


def rank_mod(rows, p):
    M = [[entry(r, j) % p for j in range(N)] for r in rows]
    rank = 0
    for col in range(N):
        piv = next((i for i in range(rank, len(M)) if M[i][col]), None)
        if piv is None:
            continue
        M[rank], M[piv] = M[piv], M[rank]
        inv = pow(M[rank][col], p - 2, p)
        M[rank] = [x * inv % p for x in M[rank]]
        for i in range(len(M)):
            if i != rank and M[i][col]:
                f = M[i][col]
                M[i] = [(x - f * y) % p for x, y in zip(M[i], M[rank])]
        rank += 1
    return rank


def signed_sums(vectors, p):
    """All sums of +-v over the given 2-component vectors, as pairs modulo p."""
    sums = {(0, 0)}
    for a, b in vectors:
        sums = {((x + a) % p, (y + b) % p) for x, y in sums} | {((x - a) % p, (y - b) % p) for x, y in sums}
    return sums


def no_sign_solution(U, p):
    """True if no sign vector x has sum_j x_j U[j] = 0 modulo p."""
    lo = signed_sums(U[: N // 2], p)
    hi = signed_sums(U[N // 2:], p)
    # x_lo + x_hi = 0 iff x_hi = -x_lo; the set lo is closed under negation.
    return lo.isdisjoint(hi)


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    path = sys.argv[1] if len(sys.argv) > 1 else os.path.join(here, "data", "seed-pair-8-19.json")
    data = json.load(open(path))
    p, A, B, rels = data["p"], data["A"], data["B"], data["relations"]
    assert is_prime(p) and p == 1000003
    assert len(A) == 24 and len(B) == 13 and len(rels) == 2
    check_orthogonal(A, "A")
    check_orthogonal(B, "B")
    r = rank_mod(A + B, p)
    assert r == N, r
    print(f"stacked rows have rank {r} modulo p = {p}")

    # Controls for the obstruction test.
    assert not no_sign_solution([(1, 0)] * N, p)
    assert no_sign_solution([(1, 0)] + [(0, 0)] * (N - 1), p)
    print("obstruction test controls passed")

    U = [[0, 0] for _ in range(N)]
    for t, rel in enumerate(rels):
        assert len(rel) == len(A) + len(B)
        assert all(isinstance(x, int) and abs(x) < p for x in rel)
        for j in range(N):
            va = sum(rel[i] * entry(A[i], j) for i in range(len(A)))
            vb = sum(rel[len(A) + i] * entry(B[i], j) for i in range(len(B)))
            assert (va + vb) % p == 0, (t, j)
            U[j][t] = va % p
    print("both relations a^T A + b^T B = 0 hold modulo p")
    assert no_sign_solution([tuple(u) for u in U], p)
    print("no sign vector x has u1.x = u2.x = 0 modulo p")

    reps = {8 * a + 19 * b for a in range(0, 30) for b in range(0, 15)}
    assert all(d in reps for d in range(126, 126 + 8 * 19))
    assert 125 not in reps
    print("every integer from 126 to 277 is 8a+19b with a,b>=0 (hence every integer from 126 on); 125 is not")
    print("seed pair check PASSED")


if __name__ == "__main__":
    main()
