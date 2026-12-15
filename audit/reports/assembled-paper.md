# Cold referee examination: "Prescribing the size of maximal partial Hadamard matrices" (draft, Dec 15 2026)

Inputs read: `audit/inputs/assembled/{paper.tex, two-thirds-paper.tex, young-v1.tex, seed-pair-8-19.json, seed_pair_check.py, kernel_sum_exact.py}`.
External sources consulted: Koukoulopoulos, arXiv:1405.6592 (ar5iv rendering; Theorem 1.3 read); Kolpakov hexagon:2612.00445v3 (PDF text extracted; equation (2) and Lemma 5 read). Not consulted: Verheiden, Orrick, Abiad–Egan–Mohnen, Beder, Bulutoglu–Kaziska, Craigen et al. Their quoted content was not checked.

Result numbering (one shared counter): Thm 1 (main), Cor 2, Thm 3 (barrier), Lemma 4 (two intervals), Lemma 5 (base), Lemma 6 (nbhd), Lemma 7 (odd), Lemma 8 (subset), Prop 9 (max), Prop 10 (odd lengths), Lemma 11 (bounded), Prop 12 (mix), Prop 13 (mixlen), Lemma 14 (kron), Lemma 15 (good), Lemma 16 (partial), Prop 17 (cert), Lemma 18 (scalar), Remark 19.

Labels: error, gap, missing hypothesis, sharpening, documentation.

## Summary of verdicts

| Result | Verdict | First issue |
|---|---|---|
| Thm 1 | PARTIAL | Inherits the gaps in Lemmas 4 and 5. All of them look fixable; no error found. |
| Cor 2 | PASS | — |
| Thm 3 | PASS | Checked by hand and by an exact finite computation |
| Lemma 4 | PARTIAL | The pivot/zero-list layout it needs (all eight types with allocation ≫ q) is asserted, not built, and is cited to the wrong section of [kline] |
| Lemma 5 | PARTIAL | s_1 must be chosen in the upper part of Kline's window (missing hypothesis); one energy bound is not explained |
| Lemma 6 | PASS | Its parenthetical justification is beside the point |
| Lemma 7 | PASS | One inaccurate phrase; checked by simulation |
| Lemma 8 | PASS | Checked by simulation |
| Prop 9 | PASS | — |
| Prop 10 | PASS (conditional on Lemmas 4–5) | — |
| Lemma 11 | PASS | — |
| Prop 12 | PASS | Constants are tracked loosely but correctly |
| Prop 13 | PASS | — |
| Lemma 14 | PASS | j ≥ 0 needs the Frobenius number; not said |
| Lemma 15 | PASS | — |
| Lemma 16 | PASS | — |
| Prop 17 | PASS | Both scripts re-run, both pass |
| Lemma 18 | PASS | — |
| Remark 19 | PARTIAL | A sketch: feasibility of the D_2 parameters is not fully checked |

No error was found that breaks a stated result. The serious items are three gaps in the construction layer of Section 2, all fixable: G1, G2 and G3 below.

---

## Section 2: the base arrays

### Parameter feasibility (Section 2, "The first prime" and "Two adjustments")
Verified:
- Y = n^{1/3}/g^2 and Q = 16K = 16g^2, so Q^2 = 256g^4.
- X ≍ n^{2/3}g^2 and H ≍ n^{1/3}g^4, so H/X^{1/6} ≍ n^{2/9}g^{11/3} ≫ Q^2.
- 1/15 + 1/10 = 1/6.
- Koukoulopoulos Thm 1.3 (checked at the source) reads: "Fix ε and consider x ≥ h ≥ 2 and 1 ≤ Q^2 ≤ h/x^{1/15+ε}". The pairs (q,n) with q ≤ Q and n ≤ x, n an integer, for which some reduced class has fewer than ch/φ(q) weighted primes number O(Qx/(log x)^A). The paper's use matches, with integer starts and the reduced class allowed to depend on P.
- Δ_P/8 = n/(128P^2) ≥ 4H for P ≤ 2Y, so failed windows contain ≫ H starts.
- The asymptotics P^3/M ≍ g^{-4}, tg^3/Δ_P ≍ g^{-3}, Δ_P/(tK) ≍ g^4 and d_0 ≍ n^{2/3}g^2 = o(n^{2/3}L^ε) are all correct.
- At most 3 primes ≍ n^{1/3}/g^2 divide m. Correct.
- Residue adjustment: rℓ ≡ (e−θ)/4 (mod 8g) with ℓ ≡ 0 (mod 3) is solvable in [8g, 32g) by CRT, and m − μ = g(e − θ − 4ℓr) ≡ 0 (mod 32K). gcd(μ,ω) = gcd(θ,ω) = 1 for θ ∈ {1,2,3,4}, using ω odd and ω ≡ 1 (mod 3). Young's B_0 and B_1 stay O(g^3), and g | B_1.
- Kolpakov (source checked): (2) gives exact packets of every length < 2^t at width 2^{F(t)}, F(t) = O(3^{log* t}). Lemma 5 says a packet of length a and width k gives a Hadamard matrix of order ka. So every multiple of W up to n is a Hadamard order, as claimed.

**G1 (gap; also documentation).** Section 2, "Second, isolate a pivot", says: "Kline's table [kline, Section 3] uses, for each mode, a long zero list and a pivot list … All eight types are distinct and have allocations ≫ q."
- *Citation.* The table (r_ij) is in [kline, Section 4] ("Choosing the two widths"), not Section 3. Kline's paper has no zero/pivot structure. It says only that "a nonnegative integer table with these margins exists by pairing two lists".
- *Substance.* Lemma 4 needs, for each of the eight types (12, 03, 33, 22, 02, 13, 32, 23), multiplicity ≥ c·q with an absolute c, so that an absolute gap radius ηq exists. A northwest-corner table with Kline's margins (x_i ≈ M/P; y_0, y_1 < P^2; y_2, y_3 ≈ 2M/(P+1)) can leave some r_{i2} or r_{i3} small or zero.
- *Fix.* A near-product table r_ij ≈ x_i y_j / E for j ∈ {2,3}, with margins corrected, gives every entry ≍ M/P ≍ q. All eight types use columns 2 and 3, which is right, since y_0 and y_1 are tiny. The paper must specify this choice, and η then depends on it. The rest of Lemma 4 is correct given the layout.

### Lemma 4 (Two intervals): PARTIAL
- Hypotheses used: gcd(2P, m) = 1, where P is chosen prime to m. 4, K and P are units mod m. The gap radius ≥ ηq and the pivot offset u ∈ [ηq, q/2 − ηq] come from the layout (G1). The exceptional list 1..ℓ lies far below ηq.
- Checked:
  - S^T Π b ≡ 0 (mod m): S^T S = S S^T = I ⊗ (nI − s_0Q_0 − s_1Q_1), and Π commutes with S.
  - The modes are S-invariant mod m.
  - Pivot multipliers: types 02 and 13 act as 4U on the zero-sum part of modes 0 and 1 (U^2 = P there). Types 32 and 23 act as 4I on modes 2 and 3. Zero types 12, 03, 33, 22 annihilate modes 0, 1, 2, 3 respectively.
  - H_U ⊗ W_k restricted to a mode has Gram K·I.
  - Only the offsets within a of u or q + u feed the outputs at O − u. Offsets 0 and q and the exceptional offsets do not, given a < ηq ≤ u.
  - Wrap signs: the z^{q+u} entry equals (z^q)_{o+q,o}(z^u)_{o,o−u}, and the z^{q−u} entry equals (z^q)_{o+q,o}(z^{−u})_{o,o+u}. The ratio of the M_2 and M_1 coefficients is therefore the same in both equations. Subtracting gives 2(I ⊗ M_1^T)y′ = 0. This is correct.
- First gap: G1.

### Lemma 5 (deleting whole groups): PARTIAL
Correct:
- Orthogonality and the deficit d_0 + 4Pl.
- The B_1 construction and its range [126, 19s_1/32 − 180], which matches Lemma 14.
- E ⊗ R^{s_1/32} ⊂ row(B_1), and hence ‖B_1y‖^2 ≥ (β/32)s_1^2.
- Lemma 4 applies with a = ⌈l/K⌉ ≤ 2c_0′q + 1.
- Differences within a half are ≡ 0 mod 4 (n/2 differing positions), so ≡ 0 mod n. ‖Πb‖^2 ≤ nth < n^2.
- The single-exception dichotomy, including j(L_0 − j)/L_0 > 1 for 2 ≤ j ≤ L_0 − 2 and L_0 > 4.
- The "One exception" contradiction: Paley half-rows contain both signs, so v vanishes there.
- The touched-column count. The non-Paley outer differences form a bounded union of intervals, and its sumset with an interval of length ≤ 2c_0′q + 1 has size O(q/P) + O(c_0′q) + o(q).

Issues:
- **G2 (missing hypothesis).** The text says "We need s_1 − h + l in that range: s_1 − h ≥ Δ_P/8 → ∞". With h ≤ N_P we get s_1 − h ≥ s_1 − N_P, which is ≥ Δ_P/8 only if s_1 ≥ N_P + Δ_P/8. Section 2 never fixes s_1. Kline allows any s_1 ∈ [N_P, N_P + Δ_P/4] in a class mod 4tK, and the smallest admissible s_1 can give s_1 − h < 126. Fix: take s_1 in [N_P + Δ_P/8, N_P + Δ_P/4]. This is possible because Δ_P/(tK) ≍ g^4 → ∞.
- **G3 (gap, fixable).** "No exception" step: s_j^2 ≥ ‖B_jy_j‖^2 ≥ λ_j‖a_j‖^2 − (O(1/P_* + c_0′) + o(1))h^2. The loss is 4‖(T_ja_j)_dropped‖^2, and the paper does not explain the bound. A per-row Cauchy–Schwarz bound fails: it gives l·(h/P)^2 ≍ c_0′h^2 g^6. The correct argument: dropped rows of T_j are supported on the touched columns. So ‖(T_ja_j)_D‖^2 ≤ (λ_j/4)·#touched·max|a_j|^2 ≤ (λ_j/4)(O(1/P + c_0′) + o(1))h. The estimate holds, but this line should be written out.
- Documentation:
  - "S^TS = SS^T, since both sides commute with the right side and S is invertible" is garbled. The correct reason is that S commutes with I ⊗ (nI − s_0Q_0 − s_1Q_1), so S^TS = S^{-1}(SS^T)S = SS^T.
  - The constant P_* is redundant, since P ≍ n^{1/3}/g^2 → ∞ automatically.
- What survives if G2 is not fixed: everything except the claim for small l, i.e. for s_1 − h + l < 126.

---

## Section 3: reflections

### Lemma 6 (D_0 neighbourhoods): PASS
- Checked against Young §3: S = I_{2q} ⊗ Z + Σ_U U ⊗ H_U ⊗ V_U, Z = I_g ⊗ T + Y ⊗ W_k, T = C(r)D_0 + BQ_0, and the support of S_b is "highest differing bit = b", so |N_j| = r.
- The count r + gθ + 4ℓgr = μ is correct. The 4ℓ shifted outer indices are distinct because ℓ < q/2.
- I also checked which other block types are harmless at a fixed spatial coordinate: Paley types, F_j ⊗ (J − 2I), F_j ⊗ J, Q_j, and R-flipped versions all give signed Walsh rows (even). D_0 gives exactly one sign reversal at p = p′.
- Documentation:
  - The parenthetical "(the type F_0 ⊗ (J−2I_P) has multiplicity u_0 = 0)" suggests that this type would be D_0. It is not D_0, and its rows at p = p′ are ±f_0, which is even. The real point is that no other type is odd at a single spatial coordinate.
  - Section 3's definition, "A reflection … all four lie in one block column", contradicts the pair reflection, which uses two block columns. The Introduction repeats it ("four columns that lie in one block column").

### Lemma 7 (J_* odd): PASS
- Hand check: X = {0,1}; Y′ = {1,3} or {0,2}; j_* ∈ N_{j_F}. The common offsets of the two pair reflections are {0, 1 (middle 0)} ∪ [−(ℓ−1), −1] ∪ [2, ℓ] ∪ [q−ℓ+1, q−1] ∪ [q+2, q+ℓ]. F masks [−(ℓ−1), −1], [q−ℓ+1, q−1] and the block row at offset 0, middle 0. The unmasked count is 2(ℓ−1)g + 1, which is odd. This needs q > 3ℓ, which holds.
- Documentation: "only at middle 0 at −ℓ itself" is wrong. At its centre −ℓ, F also acts at every middle in the support of column 0 of C(θ), at all inner indices. This is harmless because −ℓ is not a common offset.
- Simulation (scratch file `<scratch>/assembled/jstar_sim.py`): the D_0 pattern of Lemma 6 with random flips, for g ∈ {8,16}, every odd r < g, θ ∈ {1,2,3,4} and ℓ ∈ {2,3,5}. J_* was odd in every case, arrangement 1 spoiled 4μ rows and arrangement 2 spoiled 4(μ+ω).

### Lemma 8 (≥ 4g odd rows): PASS
- Checked: arrangement 1 gives 4μ ≥ 4g; arrangement 2 gives 8ω; arrangement 3 uses offsets −2ℓ (4gr), ℓ+1 (4g) and any shifted offset (4g).
- The simulation confirms that every nonempty subset gives ≥ 4g odd rows.
- Documentation: "the four rows in each of the ω block rows … : 8ω" should count both symmetric-difference sides explicitly.

### Placement
- Verified: the outer interval is [⌈l/K⌉+1, ⌈l/K⌉+3ℓ+2] mod q, and a = ⌈l/K⌉ + 3ℓ + 4 < ηq when 2c_0′ < η.
- Different arrangements use different spatial coordinates, so their spoiled sets are disjoint.

---

## Section 4, Proposition 9 (maximality after reflection): PASS
Every step checked:
- c = Ĝc′ is orthogonal to the retained rows; x is integral with ‖x‖^2 = th.
- Lemma 4 applies, because block rows outside the placement are fully retained.
- The mod-4 identity b_i − b_{i_0} ≡ 2·#{active fours odd on row i}: an even replacement shifts the inner product by 2·|disagreements| mod 4. A reference row with an unused spatial coordinate is even on every reflected four, including pair reflections at p ≠ p′.
- An odd–even difference is ≡ 2 (mod 4) and ≡ 0 (mod m), so it is ≥ n/2. Each arrangement contributes at most 2 odd rows per half. The sum over halves is ≥ (1 − s/P)g n^2 > n^2.
- Exceptional-row step: spoiled rows in a surviving half inherit orthogonality from a retained row in the same half, because tails are constant on halves. The Cauchy–Schwarz equality step is correct: ⟨c − u_i, H_j − u_j⟩ = −⟨u_i, u_j⟩ = n/L_0, and all three residual norms are √(n/L_0).

## Section 5, Proposition 10: PASS (conditional on Lemmas 4–5)
- Checked: l ≥ 1 because d − d_0 ≥ 12P; l ≤ c_1n/(4P) ≤ c_0′h.
- z ∈ {0,…,3} exists because J_* is odd.
- x ≥ 0 because μ(μ+ω) = O(g^6) = o(P), with P ≍ n^{1/3}/g^2.
- s ≤ 2P/g + μ + 3 = o(P).
- The discard count is exact because the arrangements are disjoint.

---

## Section 6: other lengths

### Lemma 11: PASS
- Checked: the bounds 2b and 4b; the energy bound 256b^2; the "a/2 per half" step via Σ mult^2 ≤ L_0(L_0 − a); the range ≤ √512·b < 23b.
- (S^TS − wI) maps into V, which gives y = S^Te/4 + v.
- The counts: the five block columns are fixed, giving ten halves. Halves with < P marked positions are determined by the majority. The "two admissible constants" argument for the |z| < b marking forces both versions to be ±b-constant, so the marked set is empty.

### Prop 12: PASS
- Checked: the support bound w/d_i from the kernel-projector diagonal. Every column not pure of type j is marked in row j (|·| < b) and in some other row, so at least one mark lies in a core.
- The union bound over marked sets and permutations is valid. The base is ≤ w^{−1/5} for s ≤ √w; the cost w^{C′(1+s/P)} is dominated because P → ∞.
- The mixed-column sign argument is valid (shift of W_b^{-1}Y in (0,2)). The zero-exposure argument uses only the permutation-invariant zero counts of z_i.
- Documentation: the requirement P ≥ 10bC′_b, implicit in "w^{C′(1+s/P)} vs w^{−s/(5b)}", is not stated. It holds because P → ∞.

### Prop 13: PASS
The ε/2 threshold and the upper bound d_i ≤ min(c_1, κ)w both check out.

### Lemma 14: PASS
- Maximality uses Σ w_i^T w_i = N·I and ker W_32 = 0. The deficit range check: 19(i+j) = d + 11i ≤ 19N + 18.
- Documentation: "j = (d − 8i)/19 ≥ 0" needs the fact that every d ≥ 126 is 8a + 19b (Frobenius number 125) together with minimality of i. This is not said. seed_pair_check.py verifies 126..277.

### Case 4J ≥ W
- W | 4J | n/32.
- Kolpakov Lemma 5 gives a Hadamard matrix of order W·(n/(32W)).
- Documentation: the paper says "as used in [kline, Section 8]". Kline builds this matrix in §7.1 ("Large powers of two"). §8 only refers to it.

### Lemma 15: PASS
- Checked: ⟨x, r_i⟩ ≡ 0 (mod 4) via a common third row, so c_i has odd denominator.
- Paley run: r_i restricted to a run is ±χ(−u), so a ∈ {−1, 0, 1}.
- Tails: rows of I lie in distinct block rows, so they are distinct rows of P_j.
- Parity of a_j: in fact a_j is odd on all h blocks, which is stronger than the 0.99h used.
- Numeric contradiction: 1.625·0.99^2 = 1.593 > 1.0201·1.3028 = 1.329.

### Lemma 16: PASS
The Walsh factors on unchanged groups force every slice to be orthogonal to the rows outside I. C^{(i)}β_l^T lies in ker C_{l,i}, so the columns of C^{(i)} lie in the kernel sum.

### "Reaching d" (128 | n, 4J < W)
Joint feasibility checked:
- d ≥ n^{2/3}L^ε ≫ n^{2/3}g^2 gives P ≤ n^{1/3}/g^2, hence P^3/M = O(J/g^4) and tg^3/(w/t^2) = O(J/g^3).
- Q^2 ≤ H/X^{1/6} holds over the whole range of Y, from a bounded Y up to n^{1/3}L^{−ε}.
- n/(2P) ∈ [d/(1+ρ)^2, d/(1+ρ)], so ρd/2 ≤ d − 32J(s_0+s_1) ≤ 3ρd once 1/P ≪ ρ. That needs c_2 ≪ 10^{-5}, which "c_2 small" covers.
- 8J|I| ≥ 8·0.45d/9600 = 3.75·10^{-4}d > 3ρd.
- Documentation: the claim "b_j = O(M/P^3)" agrees in order with Kline's O(Δ_P/(tK)).

### Proof of Theorem 1: case exhaustion
- n = bw with b = 2^{ν_2(n)−2} and w ≡ 4 (mod 8). The cases are b = 1 (Prop 10), b ∈ {2,…,16} (Prop 13; cn ≤ min(c_1,κ)n/16 ≤ min(c_1,κ)w), b ≥ 32 with 4J ≥ W (Lemma 14, range up to 19n/32 − 180 ⊇ [·, cn]), and b ≥ 32 with 4J < W (range [n^{2/3}L^ε, c_2n]).
- The cases are exhaustive and the constants are compatible. The "sufficiently large" threshold depends on ε, as stated.
- **Verdict: PARTIAL**, only through G1–G3.

### Prop 17 (certificate): PASS
- Re-ran both scripts with the venv interpreter. seed_pair_check.py reports: 24 and 13 orthogonal rows; rank 32 mod 1000003; both relations hold; no sign vector solves u_1·x ≡ u_2·x ≡ 0; controls pass. kernel_sum_exact.py reports dim E = 5 (= 24 + 13 − 32); no sign vector is orthogonal to E; the control passes. Run times were 0.2 s and 1.1 s.
- The modular lifting argument in the text is sound: Cramer's rule with a determinant that is a unit mod p, and a lifted row in E.
- Documentation: the exact-test control sits inside `if E2:`. If E2 were empty, the control would pass silently. Here it is nonempty.

---

## Section 7: Theorem 3, Lemma 18, Remark 19

### Lemma 18: PASS
The transform formulas were re-derived: A, B and (C − A)/P are integers, and |B| ≤ 2(16 − Z^2) ≤ 32. The congruences come from the diagonal and the QR/QNR off-diagonal entries (2rΔA ≡ 2n, 2rΔB ≡ 0). n ≡ 4r (mod g), and ΔC ≡ 4 on modes 2 and 3.

### Theorem 3: PASS
Every parity and residue step in both cases was checked by hand:
- Direct case: Y_F = 0 and X_F = Z_F; X_F = 0 at modes 2 and 3, so F = ±Q_0 or ±Q_1.
- General case: X − Z and Y are even; the product a·b is zero; Y_F = 0 via Parseval and the P ≡ 5 versus P ≡ 21 (mod 32) clash; the three sub-cases; and the eigenvalue ±4(P − 1) = ±(t − 4).
- The final deficit inequalities are correct. The parenthetical "g | 8(P−1)" was also verified, from the entrywise congruence at offsets with (f_1, f_2) = (1,1) and (1,−1).

Independent exact check (`<scratch>/assembled/barrier_check.py`, cross-validated at P = 5 against a full 20×20 matrix search in `p5_search.py`):
- Method: all 4096^2 pairs of Walsh–Paley blocks, g = 256. Keep the pairs with E^2 − F^2 ≡ 4I − σ_0Q_0 − σ_1Q_1 (mod g) entrywise. For each, record max |eigenvalue of F| on v_0 and v_1.
- P = 5: 192 pairs; the values are {16, 20} = {t−4, t}. The paper's claim that "for P = 5 the third possibility occurs" is confirmed: 128 of the pairs have F ≠ ±Q_j with eigenvalue ±16.
- P ∈ {13, 17, 29, 37, 41, 53, 61, 101, 197}: 64 pairs each, and always |λ| = t.
- **Sharpening (unproven, observed):** for P > 5 the entrywise congruence appears to force F = ±Q_0 or ±Q_1, so δ ≥ (g−r)t^2. This includes P = 37, 101 and 197, which are ≡ 5 (mod 32) and are not excluded by the mode-only argument. The proof uses only the mode congruences of Lemma 18, which are weaker than the entrywise hypothesis.

Hypotheses enter as follows:
- g ≥ 256: used for the mod 128 condition on B, mod 32 in (eq:ab), and mod 64 for C/4.
- m odd: makes r odd.
- P ≡ 1 (mod 4): used in the mod-8 and mod-16 steps.
- s_j ≥ h and positive semidefiniteness: used only in the final deficit bound.

### "Young meets the hypotheses": PASS
μ ≡ r and B_0 = ω(g − r) + gc_0 + K ≡ g − r (mod g), because ω ≡ 1 (mod g). All other multiplicities (B_1 = gc_1, and 4K·l for the lists and for Kline's b_j copies) are ≡ 0 (mod g). B_0 ≥ g − r gives positive semidefiniteness.

### Remark 19: PARTIAL (gap)
- Checked: D_2 commutes with R, Q_j and the Paley types. The fixed terms are 4μI + μ(t−4)Q_2 + …, and the units are PL = μ(t−4)t/(128K). The identity y_2 + (P−2)^2u + P^2z_2 = M − PL holds, z_2 is integral, and P | x_3.
- Not checked in the text: the new ρ_0 (no (t−4)d term) and the corresponding second-prime class, and the window for x_2 when L ≠ 0.
- The Introduction's "gives valid parameters at the same scale" therefore rests on a sketch.

---

## Introduction and abstract versus the body

1. *documentation (misdescription).* The abstract says: "Kline's earlier modification … its maximal matrices change size only in steps of 4P for a prime P near n^{1/3}". At fixed P, Kline's maximal arrays differ by multiples of 4tK = 16PK, through the s_1 class. Steps of 4P come from deleting whole groups, which is this paper's Section 2, not Kline's. Kline's P ≍ n^{1/3}L^{−ε}, and this paper's P ≍ n^{1/3}/g^2.
2. *documentation.* Intro ¶"Setting the deficit" and §3: "Apply G to a set of four columns that lie in one block column". Pair reflections violate this.
3. *documentation.* Intro, "A wider barrier" / Remark 19: "gives valid parameters at the same scale" is only sketched (see Remark 19).
4. The abstract's barrier sentence ("any symmetric sign blocks from its Walsh–Paley algebra") is accurate. Every ±1 element of span{T_a⊗I, T_a⊗U, T_a⊗J} is a Walsh–Paley block. The congruence/PSD structure of Young's lemma is implied by "replacing the two lowest-weight blocks", and the Introduction states it explicitly. Acceptable.
5. The main theorem, Cor 2, the "proportion tends to one" claim, the gcd claim ("no common factor": gcd(4μ, 4(μ+ω), J_*) = 1), "o(P) arrangements", and "μ, μ+ω coprime of size L^{o(1)}" are all proved in the body.

## Citation checks
- [kline, Theorem 1] (×2), [kline, §§3–5, 8], [kline, §8] (k = W^2), [kline, §5] (T_j, λ_j/4 odd, 13N_P/8 bounds), [kline, §3] (prime window and averaging), [kline, §4] (width choices), [kline, §6] (energy estimate): all match.
- **Mismatch (documentation):** "Kline's table [kline, Section 3]" should be §4, and the zero/pivot table is not in Kline at all (see G1).
- **Mismatch (documentation):** "[kolpakov, equation (2) and Lemma 5] as used in [kline, Section 8]". Kline uses it in §7.1.
- [young, Lemma 2], [young, §3, display of S], [young, §§2–3], [young, §3] Gram/residue: all match young-v1.tex (Lemma 2 is the block lemma under the shared counter).
- [kouk, Thm 1.3]: matches the source. [kolpakov, eq. (2), Lemma 5]: match v3.

## Notation clashes that cause real ambiguity (documentation)
- **c_0, c_1**: used both as Young's masks (§2, "Two adjustments"; §7) and as the absolute constants c_0′ and c_1 ("c_1 < c_0′/2"), in the same sections.
- **T**: Young's block T = C(r)D_0 + BQ_0, the matrices T_j, T = (R − zJ_*)/4 (Prop 10), the total tail size T (Prop 12), and the translations T_a (§7).
- **U**: the Paley matrix, and Young's skew shifts U in Σ_U U⊗H_U⊗V_U (Lemma 6, Lemma 4). Lemma 4 uses both within three lines.
- **p**: the second prime (s_0 = p + 1) and the spatial coordinate p ∈ F_P and p′.
- **L_0 = 2P** (half length) versus **L_0′** (total non-Paley list length); also L = log n, L_ν, L ⊂ F_2^2, and L in Remark 19.
- **Y**: the prime scale, Young's matrix Y, Y′, Y = W_bX, and the transform Y_j. **R**: the flip and the residue R ∈ [4P, 8P). **E**: the row-space intersection, the barrier block E, and Kline's E. **ℓ** versus **l**.

## Most serious findings (ranked)
1. **G1 (gap):** the layout behind Lemma 4 (all eight types with allocations ≫ q, uniform η) is asserted and cited to the wrong section of [kline]. It is needed for Lemma 4, and through it for Lemma 5, Prop 9 and Lemma 11. The fix is a near-product table.
2. **G2 (missing hypothesis):** Lemma 5 needs s_1 ≥ N_P + Δ_P/8. Without it, s_1 − h + l can fall below 126.
3. **G3 (gap):** the dropped-row energy loss in Lemma 5 "No exception" is unjustified as written. A per-row bound fails; a touched-column operator-norm bound fixes it.
4. **Abstract misdescription** of Kline's step size (4P versus 16PK).
5. **Sharpening:** computation suggests Theorem 3's |λ| = t holds for every tested P > 5 under the entrywise congruence. The t − 4 case occurs at P = 5, as the paper says.
