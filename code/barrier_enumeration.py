"""Finite enumeration behind Lemma 18 and the proof of Theorem 3 (Section 7).

Standard library only. Usage: python3 code/barrier_enumeration.py

Every Walsh--Paley block is encoded by three sign patterns on the four Walsh offsets:
x_a = +-1, and (y_a, z_a) in {(+-1, 0), (0, +-1)}. That gives 16 * 16 * 16 = 4096 blocks.
For each class P = 1 mod 4 modulo 128 (32 classes) we list the ordered pairs (E, F)
satisfying the necessary scalar congruences of Lemma 18 modulo 128:

    A_E - A_F = 4,  B_E - B_F = 0  at every mode,  C_E - C_F = 4  at modes 2 and 3,

and check the conclusion of Theorem 3 for every such pair: F acts on f_j (x) 1 for a tail
mode j in {0, 1} with |Z_j| = 4 and Z_j X_j >= 0, so with an eigenvalue of absolute value
at least 4(P - 1) = t - 4; and if E = D_2, then F = +-Q_0 or +-Q_1.

This proves the finite part of the theorem for these block types only. It does not check
the positivity hypothesis or anything asymptotic. The original Node.js script
check-redirect.mjs performs the same enumeration with a different implementation.
"""
import sys

if not __debug__:
    sys.exit("Run without -O: these checks use assert statements.")


FOUR = range(4)


def signs(t):
    return [-1 if (t >> i) & 1 else 1 for i in FOUR]


def walsh(v):
    return [sum(v[j] * (-1) ** bin(i & j).count("1") for j in FOUR) for i in FOUR]


def blocks():
    out = []
    for a in range(16):
        for b in range(16):
            for c in range(16):
                u, v = signs(b), signs(c)
                y = [(u[i] - v[i]) // 2 for i in FOUR]
                z = [(u[i] + v[i]) // 2 for i in FOUR]
                assert all(abs(y[i]) + abs(z[i]) == 1 for i in FOUR)
                out.append((tuple(walsh(signs(a))), tuple(walsh(y)), tuple(walsh(z))))
    return out


def key(blk, p, shift):
    X, Y, Z = blk
    parts = []
    for i in FOUR:
        x, y, z = X[i], Y[i], Z[i]
        parts.append(((x - z) ** 2 + p * y * y - shift) % 128)
        parts.append((2 * (x - z) * y) % 128)
        if i >= 2:
            parts.append(((x + (p - 1) * z) ** 2 - shift) % 128)
    return tuple(parts)


def is_tail(blk):
    X, _, Z = blk
    return any(abs(Z[i]) == 4 and Z[i] * X[i] >= 0 for i in (0, 1))


def is_d2(blk):
    X, Y, Z = blk
    return Z[2] == 4 and X[2] == 2 and all(X[i] == -2 for i in FOUR if i != 2) and Y == (0, 0, 0, 0)


def is_pure_tail(blk):
    X, Y, Z = blk
    return Y == (0, 0, 0, 0) and any(abs(Z[i]) == 4 and Z[i] == X[i] for i in (0, 1))


def main():
    bl = blocks()
    assert len(bl) == 4096
    assert sum(1 for b in bl if is_d2(b)) == 1
    total = direct = 0
    per_class = {}
    for p in range(1, 128, 4):
        table = {}
        for b in bl:
            table.setdefault(key(b, p, 0), []).append(b)
        count = 0
        for e in bl:
            for f in table.get(key(e, p, 4), []):
                count += 1
                assert is_tail(f), (p, e, f)
                if is_d2(e):
                    direct += 1
                    assert is_pure_tail(f), (p, f)
        per_class[p] = count
        total += count
    print(f"blocks {len(bl)}, classes {len(per_class)}, ordered pairs considered {32 * len(bl) ** 2}")
    print(f"pairs meeting the congruences {total}, of which with E = D_2: {direct}")
    assert total == 5120 and direct == 64
    # Control: with the wrong shift (A_E - A_F = 0) the tail conclusion must fail somewhere.
    p = 5
    table = {}
    for b in bl:
        table.setdefault(key(b, p, 0), []).append(b)
    assert any(not is_tail(f) for e in bl for f in table.get(key(e, p, 0), []))
    print("control passed: without the shift by 4 some partner is not a tail block")
    print("barrier enumeration PASSED")


if __name__ == "__main__":
    main()
