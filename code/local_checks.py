"""Finite checks of local ingredients of Sections 2, 5 and 6.

Standard library only. Usage: python3 code/local_checks.py

These are checks of finite facts used in the proofs, not of the asymptotic arguments.
1. Section 2, pivot table: at P = 5, 13, 17, on each Walsh mode the zero type acts as 0
   and the pivot type acts as 4U (modes 0, 1) or 4I (modes 2, 3), with U^2 = PI - J.
2. Section 6.1: for Walsh order b in {2, 4, 8, 16}, the Walsh transform of a sign column
   has squared norm b^2; a column is pure exactly when one entry is +-b; flipping the sign
   of one entry of absolute value strictly between 0 and b never gives a sign column.
3. Section 2: residue choices for ell (8g <= ell < 32g, ell = 0 mod 3, r*ell = (w - theta)/4
   mod 8g) exist for g = 8, 16, 32, 64 and every odd r and residue w, and then
   gcd(mu, omega) = 1 with omega = 1 + 4*ell*g, mu = omega*r + g*theta.
4. Section 6.2: every integer e >= 126 is 8a + 19b with a + b <= e/8; 125 is not of this form.
"""
import sys

if not __debug__:
    sys.exit("Run without -O: these checks use assert statements.")

from math import gcd

F = [[1, 1, 1, 1], [1, -1, 1, -1], [1, 1, -1, -1], [1, -1, -1, 1]]
TABLE = [(1, 2, 0, 2), (0, 3, 1, 3), (3, 3, 3, 2), (2, 2, 2, 3)]  # mode: zero type, pivot type


def pivots():
    for P in (5, 13, 17):
        res = {i * i % P for i in range(1, P)}
        U = [[0 if i == j else (1 if (i - j) % P in res else -1) for j in range(P)] for i in range(P)]
        UU = [[sum(U[i][k] * U[k][j] for k in range(P)) for j in range(P)] for i in range(P)]
        assert UU == [[P * (i == j) - 1 for j in range(P)] for i in range(P)]

        def act(a, b, j):
            # Action of F_a (x) U + F_b (x) I on Walsh mode j, as a P x P matrix.
            ca = sum(F[j][u] * F[a][0] * F[a][u] for u in range(4))
            cb = sum(F[j][u] * F[b][0] * F[b][u] for u in range(4))
            return [[ca * U[s][t] + cb * (s == t) for t in range(P)] for s in range(P)]

        for j, (a, b, c, d) in enumerate(TABLE):
            assert act(a, b, j) == [[0] * P for _ in range(P)], (P, j)
            want = [[4 * U[s][t] if j < 2 else 4 * (s == t) for t in range(P)] for s in range(P)]
            assert act(c, d, j) == want, (P, j)
        assert len({4 * a + b for (a, b, _, _) in TABLE} | {4 * c + d for (_, _, c, d) in TABLE}) == 8
    print("pivot table checked at P = 5, 13, 17: zero types vanish, pivots act as 4U or 4I")


def walsh(x):
    y = list(x)
    d = 1
    while d < len(y):
        for i in range(len(y)):
            if not i & d:
                y[i], y[i + d] = y[i] + y[i + d], y[i] - y[i + d]
        d *= 2
    return y


def mixing():
    for b in (2, 4, 8, 16):
        pure = mixed = 0
        for a in range(2 ** b):
            x = [1 - 2 * ((a >> i) & 1) for i in range(b)]
            y = walsh(x)
            assert sum(t * t for t in y) == b * b
            for j in range(b):
                assert (abs(y[j]) < b) == any(t != 0 for i, t in enumerate(y) if i != j)
            k = next((i for i, t in enumerate(y) if t != 0 and abs(t) < b), None)
            if k is None:
                pure += 1
                continue
            mixed += 1
            y[k] = -y[k]
            back = walsh(y)  # equals b times the inverse transform
            assert all(abs(t) != b for t in back)
        assert pure == 2 * b
        print(f"Walsh order {b}: pure {pure}, mixed {mixed}")


def residues():
    cases = 0
    for k in (3, 4, 5, 6):
        g = 2 ** k
        for r in range(1, g, 2):
            for w in range(4 * 8 * g):
                theta = (w - 1) % 4 + 1
                assert (w - theta) % 4 == 0
                target = (w - theta) // 4 % (8 * g)
                l0 = target * pow(r, -1, 8 * g) % (8 * g)
                ells = [l for l in range(8 * g + l0 % (8 * g), 32 * g, 8 * g) if l % 3 == 0]
                assert len(ells) == 1, (g, r, w)  # one class modulo 24g in an interval of length 24g
                ell = ells[0]
                assert (r * ell - target) % (8 * g) == 0 and 8 * g <= ell < 32 * g
                omega = 1 + 4 * ell * g
                mu = omega * r + g * theta
                assert omega % 2 == 1 and omega % 3 == 1
                assert gcd(mu, omega) == 1 and gcd(mu, mu + omega) == 1
                cases += 1
    print(f"residue choices and gcd(mu, omega) = 1 checked in {cases} cases (g = 8, 16, 32, 64)")


def coins():
    reps = {8 * a + 19 * b for a in range(40) for b in range(20)}
    assert 125 not in reps
    for e in range(126, 2000):
        i = next(i for i in range(19) if (e - 8 * i) % 19 == 0)
        j = (e - 8 * i) // 19
        assert j >= 0 and i + j <= e / 8
    print("every e from 126 to 1999 is 8a + 19b with a + b <= e/8; 125 is not of the form")


if __name__ == "__main__":
    pivots()
    mixing()
    residues()
    coins()
    print("local checks PASSED")
