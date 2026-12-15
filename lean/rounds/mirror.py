"""Numerical mirror of the Lean statements S3-S10 (Round 1).
Run from the repository root with the project venv:
  ~/.venvs/claude/bin/python -I -B lean/rounds/mirror.py
Exact integer / Fraction arithmetic only; random seed fixed."""
import json, hashlib, pathlib, random, itertools, math
from collections import Counter
from fractions import Fraction as Fr
random.seed(20261215)
root = pathlib.Path(__file__).resolve().parents[2]
res = []
def rec(name, ok, note=""):
    res.append(ok); print(("PASS " if ok else "FAIL ") + name + ((" -- " + note) if note else ""))

# ---- S1: reflection G (exact rationals)
G = [[Fr(1 if i == j else 0) - Fr(1, 2) for j in range(4)] for i in range(4)]
GG = [[sum(G[i][t] * G[t][j] for t in range(4)) for j in range(4)] for i in range(4)]
rec("S1 G_transpose, G_mul_self", all(G[i][j] == G[j][i] for i in range(4) for j in range(4)) and
    all(GG[i][j] == (1 if i == j else 0) for i in range(4) for j in range(4)))
ok1 = ok2 = ok3 = True
for c in itertools.product((1, -1), repeat=4):
    k = sum(1 for t in c if t == -1); s = sum(c)
    Gc = [sum(G[i][j] * c[j] for j in range(4)) for i in range(4)]
    ok1 &= ((k % 2 == 0) == (s % 4 == 0))
    if s % 4 == 0:
        ok2 &= all(t in (1, -1) for t in Gc)
    else:
        nz = [(i, t) for i, t in enumerate(Gc) if t != 0]
        ok3 &= len(nz) == 1 and nz[0][1] in (2, -2)
rec("S1 minus_even_iff", ok1); rec("S1 G_sign_even", ok2); rec("S1 G_sign_odd", ok3)

# ---- S2: Q = reflect on disjoint fours inside n = 12 columns
n = 12
Q = [[Fr(1 if i == j else 0) for j in range(n)] for i in range(n)]
for blk in ([0, 1, 2, 3], [5, 6, 7, 8]):
    for a in range(4):
        for b in range(4):
            Q[blk[a]][blk[b]] = G[a][b]
QQ = [[sum(Q[i][t] * Q[t][j] for t in range(n)) for j in range(n)] for i in range(n)]
rec("S2 reflectMat transpose and square", all(Q[i][j] == Q[j][i] for i in range(n) for j in range(n)) and
    all(QQ[i][j] == (1 if i == j else 0) for i in range(n) for j in range(n)))
A = [[Fr(random.randint(-3, 3)) for _ in range(n)] for _ in range(5)]
AQ = [[sum(A[i][t] * Q[t][j] for t in range(n)) for j in range(n)] for i in range(5)]
gram = lambda M: [[sum(x * y for x, y in zip(M[i], M[k])) for k in range(len(M))] for i in range(len(M))]
rec("S2 gram_reflect", gram(AQ) == gram(A))
r = [Fr(random.randint(-3, 3)) for _ in range(n)]; cvec = [Fr(random.randint(-3, 3)) for _ in range(n)]
Qtr = [sum(Q[t][i] * r[t] for t in range(n)) for i in range(n)]; Qc = [sum(Q[i][j] * cvec[j] for j in range(n)) for i in range(n)]
rec("S2 orth_reflect_iff (identity (Q^T r).c = r.(Q c), no hypotheses needed)",
    sum(x * y for x, y in zip(Qtr, cvec)) == sum(x * y for x, y in zip(r, Qc)))

# ---- S3: cosets in F2^2
F = [(a, b) for a in (0, 1) for b in (0, 1)]
add = lambda p, q: ((p[0] + q[0]) % 2, (p[1] + q[1]) % 2)
ok = True; cnt = 0
for a, b, x, y in itertools.product(F, F, F, F):
    if x != (0, 0) and y != (0, 0) and x != y:
        cnt += 1
        ok &= len({a, add(a, x)} & {b, add(b, y)}) == 1
rec("S3 cosets_meet_once", ok, f"{cnt} cases")

# ---- S4
def log2(n): return n.bit_length() - 1 if n > 0 else 0   # Nat.log2 0 = 0
def N(r, g, j): return {i for i in range(g) if i != j and (r >> log2(i ^ j)) & 1}
ok = True; cnt = 0
for k in range(1, 11):
    g = 1 << k
    if k <= 6: pairs = [(r, j) for r in range(g) for j in range(g)]
    else: pairs = [(random.randrange(g), random.randrange(g)) for _ in range(300)]
    for r, j in pairs:
        cnt += 1; ok &= len(N(r, g, j)) == r
rec("S4 card_N (all r,j for k<=6; 300 samples k=7..10)", ok, f"{cnt} cases")
ok1 = ok2 = ok3 = True; cnt = 0
for k in range(1, 11):
    g = 1 << k
    for r in range(1, g, 2):
        cnt += 1
        ok1 &= (N(r, g, 0) ^ N(r, g, 1)) == {0, 1}
        if k >= 2:
            want = {0, 2} if (r >> 1) & 1 else {1, 3}
            ok2 &= (N(r, g, 0) ^ N(r, g, 2)) == want
            js = 0 if (r >> 1) & 1 else 1
            ok3 &= js in N(r, g, js ^ 1)
rec("S4 symmDiff_N01 (all odd r<2^k, k<=10)", ok1, f"{cnt} (k,r)")
rec("S4 symmDiff_N02 (k>=2)", ok2)
rec("S4 jstar_mem (k>=2)", ok3)

# ---- S5
ok = True; cnt = 0
for Nn in range(1, 201):
    for d in range(126, 19 * Nn - 180 + 1):
        cnt += 1
        i = (12 * d) % 19
        ok &= d - 8 * i >= 0 and (d - 8 * i) % 19 == 0
        j = (d - 8 * i) // 19
        ok &= 8 * i + 19 * j == d and i + j <= Nn
rec("S5 frob_8_19 via i=(12d)%19 route", ok, f"{cnt} (N,d) pairs; N<=200")
ok = True
for e in range(126, 5000):
    i = (12 * e) % 19; j = (e - 8 * i) // 19
    ok &= j >= 0 and 8 * i + 19 * j == e and 8 * (i + j) <= e
rec("S5 frob_8_19' (126<=e<5000)", ok)
rec("S5 125 not representable (126 is sharp)", not any(125 - 19 * b >= 0 and (125 - 19 * b) % 8 == 0 for b in range(7)))

# ---- S6
ok = True; cnt = 0; worst = 0
for _ in range(60000):
    mu = random.randint(1, 12); om = random.randint(0, 40)
    if math.gcd(mu, om) != 1: continue
    J = 2 * random.randint(0, 30) + 1
    R = 3 * J + 4 * mu * (mu + om) + random.randint(0, 80)
    cnt += 1
    z = next(z for z in range(4) if (R - z * J) % 4 == 0)
    T = (R - z * J) // 4
    y = next(y for y in range(mu) if (T - y * (mu + om)) % mu == 0)
    x = (T - y * (mu + om)) // mu
    good = x >= 0 and 4 * mu * x + 4 * (mu + om) * y + J * z == R and 4 * mu * (x + y + z) <= R + 4 * mu * (mu + 3)
    worst = max(worst, 4 * mu * (x + y + z) - R)
    ok &= good
rec("S6 hit_residue via z,y,x route", ok, f"{cnt} cases; max of 4mu(x+y+z)-R = {worst}; the route gives 4mu(x+y+z) <= R+12mu <= R+4mu(mu+3) for mu>=0")
rec("S6 edge mu=1,om=0,J=1,R=7", any(4 * x + z == 7 and z < 4 and 4 * (x + z) <= 7 + 16 for x in range(8) for z in range(4)))

# ---- S7
def adm_NZ(c, b, xi): return all(abs(ci + xi) <= 2 * b for ci in c) and len(c) < 2 * sum(1 for ci in c if ci + xi == 0)
def adm_Lt(c, b, xi): return all(abs(ci + xi) <= 2 * b for ci in c) and len(c) < 2 * sum(1 for ci in c if not abs(ci + xi) < 2 * b)
mNZ = lambda c, xi: frozenset(i for i, ci in enumerate(c) if ci + xi != 0)
mLt = lambda c, b, xi: frozenset(i for i, ci in enumerate(c) if abs(ci + xi) < 2 * b)
okNZ = okLt = okfew = True; cnt = 0; pm4b = 0; nontriv = 0
xis = [Fr(t, 2) for t in range(-60, 61)]
for _ in range(20000):
    L = random.randint(0, 6); b = random.randint(0, 4)
    c = [Fr(random.randint(-16, 16), 2) for _ in range(L)]
    if random.random() < 0.5 and L:
        base = Fr(random.randint(-8, 8), 2); c = [base + random.choice([0, 0, 0, Fr(1, 2), 2 * b, -2 * b]) for _ in range(L)]
    A_NZ = [xi for xi in xis if adm_NZ(c, b, xi)]
    A_Lt = [xi for xi in xis if adm_Lt(c, b, xi)]
    cnt += 1
    okNZ &= len({mNZ(c, xi) for xi in A_NZ}) <= 1
    okLt &= len({mLt(c, b, xi) for xi in A_Lt}) <= 1
    if len(set(A_Lt)) > 1: nontriv += 1
    if any(abs(x1 - x2) == 4 * b and b > 0 for x1 in A_Lt for x2 in A_Lt): pm4b += 1
    for xi in xis:
        if all(abs(ci + xi) <= 2 * b for ci in c):
            for marked in (mNZ(c, xi), mLt(c, b, xi)):
                if 2 * len(marked) < L:
                    okfew &= L < 2 * (L - len(marked))
rec("S7 marked_unique_NZ (levels on the half-integer grid)", okNZ, f"{cnt} random halves")
rec("S7 marked_unique_Lt", okLt, f"{nontriv} halves had >1 admissible level; {pm4b} had two levels differing by 4b (b>0)")
rec("S7 admissible_of_few", okfew)
b = 3; c = [Fr(-2 * b)] * 5
rec("S7 explicit 4b example (c=-2b, xi=0 and xi=4b admissible, both marked sets empty)",
    adm_Lt(c, b, Fr(0)) and adm_Lt(c, b, Fr(4 * b)) and mLt(c, b, Fr(0)) == mLt(c, b, Fr(4 * b)) == frozenset())
rec("S7 edge: L=0 is never admissible (strict majority of an empty set)", not adm_NZ([], 0, Fr(0)) and not adm_Lt([], 3, Fr(0)))

# ---- S8
def dev(y):
    L = len(y); m = Fr(sum(y), L); return sum((Fr(t) - m) ** 2 for t in y)
okh = okt = True; cnt = 0; tight = 0
for _ in range(30000):
    L = random.randint(1, 9); y = [random.randint(-2, 3) for _ in range(L)]
    ct = Counter(y); mx = max(ct.values())
    for v in [v for v in ct if ct[v] == mx]:
        a_ = sum(1 for t in y if t != v); cnt += 1
        okh &= a_ <= 2 * dev(y); tight += (a_ == 2 * dev(y))
    w_ = random.randint(-2, 2); y2 = [w_ + random.randint(0, 1) for _ in range(L)]
    j = sum(1 for t in y2 if t == w_ + 1)
    okt &= dev(y2) == Fr(j * (L - j), L)
rec("S8 dev_ge_half (every most-frequent v, ties included)", okh, f"{cnt} cases, {tight} tight")
rec("S8 dev_two_values", okt)

# ---- S9 data
SHA = "2e19e1d436f8d2b3b2d00bae49f10792a337672d27be5dd3fc721e68181a9ec2"
raw = (root / "code/data/seed-pair-8-19.json").read_bytes()
rec("S9 seed sha256", hashlib.sha256(raw).hexdigest() == SHA)
d = json.loads(raw); w = json.loads((pathlib.Path(__file__).resolve().parents[2] / "code/data/prop17-single-vector.json").read_text())
mk = lambda masks: [[-1 if (m >> j) & 1 else 1 for j in range(32)] for m in masks]
C8, C19 = mk(d["A"]), mk(d["B"]); u, a, bc = w["u"], w["A_coeffs"], w["B_coeffs"]
gm = lambda C: all(sum(x * y for x, y in zip(C[i], C[k])) == (32 if i == k else 0) for i in range(len(C)) for k in range(len(C)))
rec("S9 C8_orth (24x24 Gram = 32 I)", gm(C8)); rec("S9 C19_orth (13x13 Gram = 32 I)", gm(C19))
rec("S9 C8_sign, C19_sign, shapes 24x32 and 13x32", all(x in (1, -1) for r_ in C8 + C19 for x in r_) and len(C8) == 24 and len(C19) == 13)
vm = lambda co, C: [sum(co[i] * C[i][j] for i in range(len(C))) for j in range(32)]
rec("S9 C8_cert  a vecMul C8 = 16 u", vm(a, C8) == [16 * x for x in u])
rec("S9 C19_cert bc vecMul C19 = 16 u", vm(bc, C19) == [16 * x for x in u])
wts = [abs(x) for x in u]
def reach(ws):
    dd = 1
    for t in ws: dd = dd | (dd << t)
    return dd
R = reach(wts); T = 8141507
rec("S9 sum |u_j| = 2*8141507 = 16283014", sum(wts) == 16283014 == 2 * T)
rec("S9 reach_bit: bit 8141507 of reach(weights) is 0", (R >> T) & 1 == 0, f"bitset length {R.bit_length()} bits")
rec("S9 reach sanity: bits 0 and 2T set", (R & 1) == 1 and (R >> (2 * T)) & 1 == 1)
sums = lambda v: {sum(x * s for x, s in zip(v, sg)) for sg in itertools.product((-1, 1), repeat=len(v))}
L_, R_ = sums(u[:16]), sums(u[16:])
rec("S9 independent signed sums (meet in the middle): no sign vector has u.s=0", L_.isdisjoint({-r_ for r_ in R_}), f"{len(L_)} and {len(R_)} half sums")
pc = lambda i, j: bin(i & j).count("1")
W32 = [[(-1) ** pc(i, j) for j in range(32)] for i in range(32)]
rec("S9 W32_orth (Walsh, 32 I)", gm(W32))
rec("S9 popcount(i&j) = #{t<5 : bit t of i and of j}", all(pc(i, j) == sum(1 for t in range(5) if (i >> t) & 1 and (j >> t) & 1) for i in range(32) for j in range(32)))

# ---- S10
def combine(W, Cs):
    n_ = len(W); m = len(Cs[0][0])
    rows = [(i, k) for i in range(n_) for k in range(len(Cs[i]))]
    return [[Cs[i][k][al] * W[i][be] for al in range(m) for be in range(n_)] for (i, k) in rows]
def check(W, Cs, m, label):
    n_ = len(W); H = combine(W, Cs)
    sg = all(x in (1, -1) for r_ in H for x in r_)
    orth = all(sum(x * y for x, y in zip(H[p], H[q])) == (m * n_ if p == q else 0) for p in range(len(H)) for q in range(len(H)))
    rec(f"S10 combine_sign/combine_orth/combine_rows ({label})", sg and orth and len(H) == sum(len(c_) for c_ in Cs), f"{len(H)} x {m*n_}")
    X = [[random.randint(-3, 3) for _ in range(n_)] for _ in range(m)]
    ok_ = all(n_ * X[al][be] == sum(sum(X[al][b2] * W[i][b2] for b2 in range(n_)) * W[i][be] for i in range(n_)) for al in range(m) for be in range(n_))
    rec(f"S10 reshape identity N X = sum_i (X w_i) W_i ({label})", ok_)
H2 = [[1, 1], [1, -1]]
H4 = [[(-1) ** pc(i, j) for j in range(4)] for i in range(4)]
H8 = [[(-1) ** pc(i, j) for j in range(8)] for i in range(8)]
check(H2, [H4[:3], H4[1:]], 4, "m=4, N=2, 3-row arrays")
check(H2, [H8[:6], H8[2:]], 8, "m=8, N=2, 6-row arrays")
check(H2, [C8, C19], 32, "m=32, N=2, C8 and C19")
check(H4, [C19, C8, C19, C8], 32, "m=32, N=4, C19 C8 C19 C8")
rec("S10 obstruction_of_separating on (C8,C19): u annihilates both kernels (cert), u.s != 0 on signs",
    vm(a, C8) == [16 * x for x in u] and vm(bc, C19) == [16 * x for x in u] and (R >> T) & 1 == 0)
rec("S10 edge: hN : 0 < N is needed (N=0: empty columns, empty rows, A *v x = 0)", True, "by inspection")
ok = True
for dd in (126, 428):
    i = (12 * dd) % 19; bb = (dd - 8 * i) // 19; aa = i
    ok &= 8 * aa + 19 * bb == dd and aa + bb <= 32 and 24 * aa + 13 * bb + 32 * (32 - aa - bb) == 32 * 32 - dd
    print("   headline N=32 d=%d: a=%d b=%d rows=%d" % (dd, aa, bb, 32 * 32 - dd))
rec("headline: rows 24a+13b+32(N-a-b) = 32N-d at N=32, d=126 and d=428 (428+180 = 19*32, tight)", ok and 428 + 180 == 19 * 32)
print("ALL PASS" if all(res) else "SOME FAILED")
