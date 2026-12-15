# Audit report: width-32 certificates, reflection and redirection checks

Examiner: Claude (Opus 5.5), working alone, 15 December 2026.
Materials (read only): `audit/inputs/certificates/` (`certificates.json`, `check.mjs`, `spectrum.md`, `check-reflection.mjs`, `reflection.md`, `check-redirect.mjs`, `redirect.md`).
My scripts: `<scratch>/certificates/`.

## Verdicts

| Item | Verdict | One line |
|---|---|---|
| 1. Finite facts about the (8,19) pair | **PASS** | All four facts reproduced with independent code. An exact rational computation also confirms them without any modular step. |
| 2. Modular result implies "no ±1 vector in ker_Q A + ker_Q B" | **PASS** | The lifting argument is correct. I carried it out explicitly on the data. No real-number or projection step is needed. |
| 3. Each array maximal; hypothesis for free mixing | **PASS** | Both arrays are maximal. The kernel sum has no ±1 vector, which is the hypothesis in spectrum.md lines 21–25. |
| 4. What the reflection and redirection checkers test | **PARTIAL** | Outputs reproduced independently: 336/336 layouts match, and the counts 5120 and 64 match. These tests check only local layouts and necessary congruences, and the redirect "Gram" block is algebraic identities (details below). |
| 5. Ways a test could pass vacuously | **PASS with one finding** | No vacuous pass in `check.mjs` or `check-reflection.mjs`. Bit order, overflow and the symmetric-set shortcut are sound. In `check-redirect.mjs` lines 33–65, every equality is an identity in the definitions. |

**Overall: PARTIAL.** Items 1–3, the (8,19) certificate and the mixing argument it feeds, are established without reservation. The overall verdict is PARTIAL only because of items 4–5. The reflection and redirection checkers verify local layouts, residues and necessary congruences. They do not touch the asymptotic statements, as both notes say. One block of `check-redirect.mjs` cannot fail. I found no counterexample to anything claimed.

**First gap** (outside the certificate): `reflection.md` lines 72–78 list where the $D_0$ blocks sit ("directly from Young's $Z$ and the exceptional list"). `check-reflection.mjs` lines 25–41 take that list as input and do not derive it. Every count in Sections 2–3 depends on it. For `redirect.md`, the first link that no check covers is Section 3, line 91 ("testing the forced direction and using positivity"), together with the Section 1 Gram formula. That formula is written as scalars and was never computed from a matrix.

---

## Item 1. Finite facts about the (8,19) pair (`certificates.json`, `pairs[5]`)

`pairs[5]` is the only pair with row counts (24,13) (pair_check.py prints `pairs with (24,13) rows: [5]`). A is 24×32 (deficit 8) and B is 13×32 (deficit 19). Both coefficient lists have length 37.

My code (`pair_check.py`) is written from the specification, not ported from `check.mjs`. It decodes bit j as column j. It does Gram checks over Z, Gauss–Jordan mod p with inverses (not the checker's cross-multiplication), and checks each relation entry by entry. It then runs its own meet-in-the-middle with explicit negation of the upper half. The checker instead relies on symmetry of the half-sets.

```
$ <venv>/bin/python -I pair_check.py .../certificates.json main
p prime: True
== pair 5 (8,19): A 24x32 (deficit 8), B 13x32 (deficit 19)
  rows orthogonal within A: True  within B: True
  rank D mod p: 32  rank D over Q: 32
  list 0: a^T A + b^T B = 0 mod p: True; exactly over Z: False; max|entry| 997565
  list 1: a^T A + b^T B = 0 mod p: True; exactly over Z: False; max|entry| 982769
  u1,u2 linearly independent mod p: True
  modular obstruction (no +-1 x with u1x=u2x=0 mod p): True  (half-set sizes 65536,65536)
  u1,u2 in rowspace A mod p: True  in rowspace B mod p: True
  dim(rowA cap rowB) over Q: 5 -> dim(kerA+kerB) = 27
  +-1 vectors in kerA+kerB (exact, up to 4 shown): []
  +-1 vectors in ker A: []      +-1 vectors in ker B: []
```

The relations hold mod p but not over Z, as expected for residues. Each half-set has 65536 distinct residue pairs, so the modular map is injective on each half.

**Exact cross-check, with no modular arithmetic.** Over Q, rowA ∩ rowB has dimension 24+13−32 = 5. I took an integer basis W (5×32, max |entry| 13981) from the rational left kernel of D=[A;B]. Then kerA+kerB = W^⊥, and an exact integer meet-in-the-middle finds **no** ±1 x with Wx = 0.

**Positive controls** (`controls.py`), all as expected:

- Deleting row 23 of A gives 2 hits, the deleted row and its negative.
- Deleting row 12 of B gives 196 hits, including the deleted row.
- The kernel-sum pipeline on (A[:23], B) finds A[23].
- Two random combinations of that W mod p make the modular obstruction return False.
- With only one list (u1 alone, or u2 alone), the modular obstruction returns **False**. So the two-list certificate has teeth: one congruence does not obstruct.

`node check.mjs` also passes, with output `Simultaneous modular certificate passed for 8 19` and the other lines.

## Item 2. From the modular result to the rational and real statement

**Claim.** If D=[A;B] has rank 32 mod p, and (a_k,b_k) (k=1,2) satisfy a_kᵀA+b_kᵀB ≡ 0 (mod p) with no ±1 x such that u_1·x ≡ u_2·x ≡ 0, then (ker_Q A + ker_Q B) ∩ {±1}³² = ∅.

**Proof check.**

1. *Lifting.* Pick 32 rows S with det D_S ≢ 0 (mod p). Fix integer lifts of the coefficients on the other rows F, then solve c_Sᵀ D_S = −c_Fᵀ D_F over Q. By Cramer's rule every denominator divides det D_S, which is prime to p. Mod p the system has a unique solution, and the given residues satisfy it, so the lift reduces to (a_k,b_k). Correct. The exact condition is rank_p D = rank_Q D: the reduction of the saturated Z_(p)-left kernel is onto the F_p-left kernel exactly then. Full rank 32 mod p ensures this.
2. *Annihilation.* The lift gives u_k^Q = a_kᵀA = −b_kᵀB ∈ rowA ∩ rowB (over Q). For y∈ker A and z∈ker B, u_k^Q·(y+z) = a_kᵀAy − b_kᵀBz = 0.
3. *Reduction.* If x ∈ {±1}³² lies in the sum, then u_k^Q·x = 0 in Z_(p), so u_k·x ≡ 0 for k=1,2. That contradicts the modular check. ∎
4. *The rational and real kernels agree.* ker_R C = R⊗ker_Q C for rational C, so the real sum is R⊗(rational sum). A rational vector lying in the real span of a rational basis lies in its rational span, since the linear system has rational coefficients. Equivalently, the orthogonal projector onto rowA∩rowB is rational. So the real and rational statements are equivalent. In fact spectrum.md never leaves Q: from hX = Σ_i (Xw_iᵀ)w_i, each column satisfies h·x_k = Σ_i ±y_i with y_i = Xw_iᵀ ∈ ker_Q C_i. No projection argument is used.
5. *The remark "avoids any assumption on whether p divides h"* (spectrum.md line 37; check.mjs lines 17–18) is true but has no content: h never enters the lifting.

**Lifting carried out on the data** (`lift_check.py`):

```
selected 32 free rows [32, 33, 34, 35, 36]
det(D_S) = 201184802553894797312  det mod p = 793421
u1: exact rational relation True; denominators prime to p True; reduces to given list True; lifted u reduces to u mod p True; max denominator 5584
u2: (same, all True)
```

**What exactly suffices for mixing.** Let C_1,…,C_h be the width-32 arrays placed in a Kronecker layout. Full Walsh blocks have kernel 0. The sufficient condition is that **Σ_i ker_Q C_i contains no ±1 vector**. For this pair it reads (ker_Q A + ker_Q B) ∩ {±1}³² = ∅, equivalently "no ±1 vector is annihilated by rowA∩rowB". This condition implies that each array is maximal on its own. The converse fails.

**Concrete evidence that individual maximality is not enough.** For the `special` pair (deficits 18, 19), both arrays are individually maximal (no ±1 vector in ker A or in ker B, exact check). Yet rowA∩rowB is spanned by the all-ones vector, so kerA+kerB = 𝟏^⊥. It contains every balanced ±1 vector, for example mask 0xffff (verified exactly). The certificate proves more than needed: it excludes ±1 vectors from the 30-dimensional annihilator of the two lifted u's, which contains the 27-dimensional kerA+kerB. I claim sufficiency only. I did not show that some particular layout built from the special pair fails to be maximal. spectrum.md's separate two-index argument for 37 handles that pair, and it checks out (see item 5).

## Item 3. Maximality and the mixing hypothesis

- A (24×32, deficit 8): **maximal**. Exact meet-in-the-middle over Z: no ±1 x with Ax=0.
- B (13×32, deficit 19): **maximal**, by the same check.
- The pair satisfies the hypothesis of spectrum.md lines 21–25 ("collection of arrays whose kernel sum contains no sign vector"). This is shown both by the modular certificate with lifting and by the exact computation over W. Copies of A and B can therefore be placed freely in the blocks v⊗w_i, together with full Walsh blocks. The resulting family is orthogonal with deficit 8i+19j and is maximal. I also re-derived the reshaping argument: (v⊗w_i)·z = vᵀXw_iᵀ, and Σ_i w_iᵀw_i = hI.
- For completeness, all seven pairs pass the same exact kernel-sum test (dim rowA∩rowB = 12, 10, 9, 7, 6, 5, 3 respectively; no ±1 vectors). The interval argument (spectrum.md line 49) mixes arrays only within one pair, so cross-pair sums are never needed.

## Item 4. What the reflection and redirection checkers actually test

### `check-reflection.mjs`

| Lines | What is tested | What reflection.md says (line 154) and the gap |
|---|---|---|
| 6–12 | For all 16 sign quadruples, G=I−J/2 preserves norm, gives odd (sign) entries iff the minus count is even, and is an involution. | "sign parity under the involution": accurate. Norm 4 with even entries forces one ±2 and three zeros, as the note states. |
| 15–22 | For g∈{8,16,32}, every odd r<g and every w mod 32g: there is ℓ≡0 (mod 3), 8g≤ℓ<32g, with 4rℓ≡w−θ (mod 32g), and gcd(Ar+gθ, A)=1. | "residue choices": accurate but finite. The general case is a one-line CRT: ℓ ≡ r⁻¹(w−θ)/4 mod 8g and ℓ≡0 mod 3 has exactly one solution in any window of length 24g. A is odd and ≡1 (mod 3), so gcd(gθ,A)=1. This is realizability of parameters only. It does not check that Young's construction stays valid with them. |
| 25–52 | "Local layouts": g∈{8,16,32}, odd r, **ℓ∈{1,3,5}**, θ∈{1..4}. D₀ block rows are encoded from the note's bullet list (lines 72–78), with one specific flip pattern (a+u+b+anti parity). Asserts: event-1 cost 4D, event-2 cost 4(D+A), event-3 cost J_* odd, and every nonempty subset of the event-3 reflections spoils ≥4g rows an odd number of times. | "costs and binary incidence bounds in small local layouts": accurate. The layout is the note's own description, re-encoded, so this checks internal consistency of the counting. It does not verify Young's Z. The tested ℓ are all odd and far below the actual range 8g≤ℓ<32g. |
| 56–71 | For L of size 2, block types in {D₀,W₀} or equal types, any α, flip and sign: the product over the 2+2 reflected entries is negative iff p=p′, the types differ and α⊕flip∈L. A single block's four-entry product is negative iff it is D₀ at p=p′. | Supports the parity rule of reflection.md line 82, for the type pairs the note says occur. Which types occur where is assumed, not checked. |
| 74–92 | Scalar toy (M₁=3, M₂=7, q∈{33,53}, u∈{6,10}, a∈{1,3,5}) of the two transposed-shift equations, restricted to the two intervals. | "selected signed shifts": accurate. Only the four partner terms are present, so isolation from other offsets (reflection.md line 55) is not tested. |

**Independent re-implementation** (`reflection_layout.py`, written from the note's text). The flip is a free function of (outer, anti, middle), with modes none, parity and random. Each event is a set of row indices; union gives the cost and symmetric difference gives the odd-incidence counts.

```
g=8,  ℓ∈{1..6}, θ∈{1..4}, 3 flip modes:  cases 288 failures 0
g=16, ℓ∈{1,2,4}, θ∈{1,4}, 2 flip modes:  cases 96 failures 0
g=32, ℓ∈{1,2,3}, θ∈{1..4}, random flip:  cases 192 failures 0
g=8,  ℓ=66 (actual regime, ℓ≡0 mod 3, 8g≤ℓ<32g):   cases 8 failures 0
g=16, ℓ=129 (actual regime), r=1,7,15: all True, e.g. r=15: D4=495548=4D, E2=528576=4(D+A), J*=532791 (odd), min subset 33028 ≥ 64
```

**Direct comparison.** I copied the checker to scratch (`refl_logged.mjs`) and added one line to print (g,r,ℓ,θ,one,two,odd,min). Against my code with *random* flips: `compared 336 rows; mismatches 0`. The costs and incidence counts do not depend on the flip pattern: the Walsh pair {0,1} is flip-invariant and {0,2}↦{1,3} meets {0,1} in one point either way. So the checker's single flip model loses nothing here. By hand, the parity of J_* is the number of block rows where both pairs act and the full reflection does not. That number is 1 for every ℓ≥1, which matches note line 96. It does not depend on the parity of ℓ.

**Not tested by anything:**

- Section 1 (core preparation, two-interval lemma in matrix form)
- Section 4 (maximality after reflections: the variance and residual arguments)
- Section 5 (hitting every d; this relies on J_* odd, gcd(D,A)=1 and D(D+A)=o(P), and only the first two are checked)
- Section 6 (other lengths, pass-4 mixing)
- every asymptotic estimate

The note says this correctly (line 154).

### `check-redirect.mjs`

| Lines | What is tested | Comment |
|---|---|---|
| 5–32 | All 4096 blocks (x_a=±1, (y_a,z_a)∈{(±1,0),(0,±1)}), for each of the 32 classes P≡1 (mod 4) mod 128. Every ordered pair (E,F) satisfying A_E−A_F≡4, B_E≡B_F on all modes and C_E−C_F≡4 on modes 2,3 (mod 128) has F a "tail" block (some j∈{0,1} with \|Z_j\|=4 and X_jZ_j≥0, i.e. \|X_j+(P−1)Z_j\|≥t−4). For E=D₂, F=±Q₀ or ±Q₁. | These are **necessary congruences**. Because the claim is an impossibility ("under (1), F must…"), exhausting all pairs that satisfy the necessary conditions is a complete proof of the redirect.md Section 2 Claim for this block family. It rests on the derivation of the mod-128 congruences from (1), which needs g≥256. No match is shown to be realizable, and none needs to be. |
| 33–65 | 128 "scalar Gram, multiplicity and width controls" at g=256, P=7340033, M=P⁴+jP+5, odd j<256. | See item 5: every asserted equality is an algebraic identity. Only nonnegativity, the width window and s_j≥h carry content, at one parameter instance with θ∈{1,3} only. |

**Independent re-implementation** (`redirect_check.py`: my own block parametrization, Walsh characters and signatures; I checked the claim's scalar bound directly at two lifts P≡p (mod 128)):

```
total matches 5120 direct (E=D2) 64 violations of claim 0
classes with direct matches: [1, 9, 17, ..., 121]  all ≡1 mod 8: True  (16 classes)
E=D3 matches 64 non-(±Q0,±Q1) 0
mode formula A I + B U + (C-A)J/P verified on P=5,13,17 (90 random blocks x 4 modes)
```

The counts match the checker (`{total: 5120, direct: 64}`). The 16 classes with direct matches confirm the side condition g∣16(P−1) (P≡1 mod 8) of redirect.md line 64. I verified the mode formula against explicit 4P×4P sign matrices. I also re-derived by hand the step from (1) to "ΔA≡4, ΔB≡0 (mod g/2), ΔC≡4 (mod g)": subtract the residue and non-residue coordinates, then average them against the diagonal. It is correct, using n≡4r (mod g) and r odd. The redirect.md line 95 description is accurate except for "check the redirected Gram on all eight spaces" (see item 5).

**Not tested:**

- the Section 1 Gram formula for D₂ in Young's construction (scalars only, never computed from a matrix)
- the Siegel–Walfisz feasibility
- Section 3's positivity step δ≥(g−r)(t−4)². I checked the subsequent algebra 2n≤δ(√δ+6) ⇒ δ≥(2n)^{2/3}−O(n^{1/3}) by hand, and it is fine.

## Item 5. Ways a test could pass vacuously

**`check.mjs`. No vacuous path found.**

- *Bit order.* `entry(r,j)=1-2*((r>>>j)&1)` with 0≤r<2³² asserted (line 9) matches the specification, and my Python decoding agrees. Any consistent bit-order error would permute all columns of A and B together, which changes none of orthogonality, rank, the relations or the kernel-sum property. So bit order cannot cause a false pass.
- *Overflow.* Keys `mod(u+a)*p+mod(v+b)` are < p² ≈ 1.000006×10¹², and the elimination products `a*M[l][k]` are < p². Coefficient sums satisfy |Σ| ≤ 37·10⁶. All are far below 2⁵³ ≈ 9.007×10¹⁵, so spectrum.md line 39 is correct.
- *Symmetric-set shortcut* (lines 43–47). Each half-sum set is closed under negation (flip every sign in that half), so L₁∩L₂=∅ ⇔ no s₁+s₂=0. My version, which negates explicitly, gives the same answer. Built-in controls (line 48 expects false, line 49 expects true) guard against a trivially passing `obstruct`.
- *Rank* (lines 19–30). `assert(i>=j)` fails if any pivot is missing. Multiplying a row by a nonzero pivot preserves rank.
- *Special case* (lines 68–104). `1<<31` is negative in JS, but `parity` terminates and `>>>` decodes it correctly. My independent GF(2) solve gives rank 26 and 2⁶=64 supports, and finds **0** supports admitting (u,v) (`special_check.py`). Also 0 of 3000 random supports outside the parity filter admit (u,v). Controls on lines 99 and 102 are present. Both orders of `hits` short-circuit evaluate the same conjunction.
- *Minor.* The comment on lines 17–18 (h divisible by p) is beside the point, as noted in item 2. The residue loop on line 110 checks only d=126..144, but the general argument (spectrum.md line 49) is a correct two-line proof: 19(i+j)=d+11i≤19h+18 ⇒ i+j≤h.

**`check-reflection.mjs`. No vacuous path found.**

- The ℓ search returns `undefined` on failure, so `l>=8*g` asserts false.
- `&1` on negative integers gives the right parity in two's complement.
- The layout loop covers offsets −2ℓ..ℓ+1, both antipodes and all g² (middle, inner) pairs. It ran 336 cases with nonzero counts (compared above).
- The limits are scope, not vacuity: ℓ is small and odd, and the layout is self-encoded.

**`check-redirect.mjs`. One finding.**

- Lines 5–32 are sound. `&127` gives the correct residue mod 128 for negative values. Reducing P mod 128 is valid because every quantity is an integer polynomial in P.
- **Lines 33–65 cannot fail on their equalities.** y_i is *defined* (line 46) as M−Px_i−4u[i=2], s_i is defined from b_i (line 50), z₃ is defined as x₃/P, E as 4(M−u)/(P+1), and L as d(P−1)/(8K). Given these definitions, a symbolic check (`redirect_tautology.py`) gives:
  ```
  mode 0..3: diagonal identity residual = 0; constant identity residual = 0
  total order residual n-(h t+s0+s1) = 0
  sum(x)-sum(y) = 0
  ```
  BigInt division truncates, so the identities would catch non-integral z₂ or z₃. But integrality also follows algebraically from the chosen congruences: x₂≡L−4u, and x₃≡E−4M+4u≡0 (mod P) because E(P+1)=4(M−u). The only content that can fail is nonnegativity of x,y,z,b, the window N≤s_j≤N+n/(4t²), and s_j≥h, at one (g,P,M) family with θ∈{1,3}. redirect.md line 95 ("check the redirected Gram on all eight spaces, the widths and the total order") overstates this. The block confirms that the note's scalar formulas are self-consistent and nonnegative at one instance. It does not check a Gram computation.

## What survives

- **Established:** the (8,19) pair, and all seven pairs, satisfy the kernel-sum hypothesis, both arrays of each pair are maximal, and the deficit-37 two-index argument passes. So the Kronecker mixing of spectrum.md gives maximal families for every deficit 8i+19j with i+j≤h. This covers 126≤d≤19h−180, plus the finite list. This rests on the certificate, the lifting proof and the mixing lemma, all re-derived here.
- **Established as finite facts only:** the local counts of reflection.md Sections 2–3, under its own block list, now confirmed also in the actual ℓ regime. The redirect.md Section 2 Claim for the 4096-block family, conditional on g≥256 and the (verified) derivation of the congruences.
- **Not established by any check:** the asymptotic statements of reflection.md (Sections 1, 4–6) and redirect.md (Sections 1 and 3), the D₀ block list from Young's Z, and the inputs from the earlier passes.

## Commands run (all single-process, each under 15 s CPU)

```
node check.mjs                 # passes; prints the 7 pair lines, 37, gaps 1..7 9 10 11 13 21, residue
node check-reflection.mjs      # "336 local layouts passed. ..."
node check-redirect.mjs        # {rawBlocks:4096, orderedPairsConsidered:536870912, total:5120, direct:64}; "128 ... passed"
PY=<venv>/bin/python; S=<scratch>/certificates
$PY -I $S/pair_check.py certificates.json main|all|special
$PY -I $S/controls.py certificates.json
$PY -I $S/lift_check.py certificates.json
$PY -I $S/special_check.py certificates.json
$PY -I $S/reflection_layout.py "[(8,[1,2,3,4,5,6])]" "(1,2,3,4)" none,parity,random   # and the other plans above
node $S/refl_logged.mjs | grep ^ROW > $S/js_rows.txt   # then compared with reflection_layout.run
$PY -I $S/redirect_check.py
$PY -I $S/redirect_tautology.py
```

(Node was run from the path given in the brief. One first attempt at the layout script with ℓ=128 at g=16 for all r exceeded the CPU budget. I stopped it by PID and reran with the smaller plans shown.)
