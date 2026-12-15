# Examination of `redirect.md` (barrier note), 15 December 2026

Materials: `audit/inputs/barrier/{redirect.md, young-v1.tex, two-thirds-paper.tex, check-redirect.mjs, young-low-mask-check.mjs}`. Line numbers below refer to `redirect.md` unless stated otherwise.

## Overall verdict: PASS

The obstruction theorem of Sections 2–3 is correct as stated, under its stated hypotheses. Every step was checked by hand. Two independent computations reproduce it. The first builds every block as an explicit matrix and tests the full matrix congruence (1). The second re-enumerates the scalar congruences with a different block encoding. The feasibility example of Section 1 is also correct, at the level of rigor of the two-thirds paper. I found no error and no gap that breaks a step. I found several documentation issues, one necessary condition that can be sharpened, and some scope remarks (listed at the end). The note claims an asymptotic barrier with the same leading term as two-thirds-paper Section 2, under different hypotheses. Neither statement contains the other (item 6).

| Item | Verdict |
|---|---|
| 1. Algebra (offsets, transforms, A, B, C) | PASS |
| 2. Congruences mod 128, test vectors, no division | PASS (the C congruence in fact holds mod g) |
| 3. Direct case and "both blocks free" | PASS (documentation issues only) |
| 4. Positivity, eigenvectors, asymptotics | PASS |
| 5. Feasibility example (Section 1) | PASS at paper rigor; the script checks arithmetic only |
| 6. Comparison with two-thirds-paper Section 2 | Neither contains the other; same leading constant |

## Item 1. Algebra — PASS

**Setting (l. 39–44).** Index the t = 4P coordinates by (α, p) ∈ F₂² × F_P. A block is Σ_a T_a ⊗ M_a, where T_a is translation by a and M_a = x_a I + y_a U + z_a (J − I). Its entry depends on α+β, so it is symmetric because U is (P ≡ 1 mod 4). It is a sign matrix exactly when x_a = ±1 and y_a ψ + z_a = ±1 for ψ = ±1, which means (y_a, z_a) ∈ {(±1,0),(0,±1)}. So the class is exactly the sign matrices in span{T_a⊗I, T_a⊗U, T_a⊗(J−I)}.

**Membership.** D₀, D₂, D₃, Q_j, F_i⊗U ± F_j⊗I, F_j⊗(J−2I) and F_j⊗J all lie in the class, and so do their products with R = T_{e₁}⊗I. For example, D₂ = Q₂ − 2I has x_a = z_a = χ₂(a) for a ≠ 0, and x₀ = −1, z₀ = 1, y = 0.

**Modes (l. 50–55).** Since T_a f_j = χ_j(a) f_j, the block acts on f_j ⊗ ℝ^P by X_j I + Y_j U + Z_j(J − I), with X = Σ_a χ_j(a) x_a and so on. Using U² = PI − J, UJ = 0 and J² = PJ, the square is

(X−Z)² + PY² on I, 2(X−Z)Y on U, and −Y² + 2(X−Z)Z + PZ² on J.

On the constant vector the eigenvalue is X + (P−1)Z, so A + P·(J coefficient) = C. Hence the J coefficient is (C − A)/P, and it is an **integer**. This confirms the displayed formulas at l. 52–55.

**Verification.** `matrix_check.py` compares E²(f_j⊗e₀) with the predicted vector for all 4096 blocks and all 4 modes, at P = 5, 13, 17, 29, 37. There were 0 failures. The same script confirms that each v_j is an exact eigenvector of every block.

**|B| ≤ 32 (l. 60).** True, but it needs slightly more than the stated |X| ≤ 4, |Y|+|Z| ≤ 4. Use |X−Z|·|Y| ≤ (4+|Z|)(4−|Z|) ≤ 16. Documentation issue only.

## Item 2. Scalar congruences — PASS

**Where the hypotheses enter.** m is odd, so r = m mod g is odd and invertible mod g. Also n = 4m ≡ 4r (mod g).

**Test vectors.** Apply (1) to f_j ⊗ e_i. Both sides are integer matrices, and f_j has ±1 entries, so componentwise this gives

n e_i − 4s_j[j tail]·**1** ≡ r(ΔA e_i + ΔB U e_i + ΔG J e_i) (mod g), with G = (C−A)/P an integer.

Three entries matter: p = i (diagonal), a residue and a nonresidue (both exist since P ≥ 5). The two off-diagonal entries differ by 2rΔB ≡ 0. The diagonal minus each off-diagonal entry gives n ≡ r(ΔA ∓ ΔB), and the sum gives 2n ≡ 2rΔA. Hence ΔB ≡ 0 and ΔA ≡ 4 mod g/2, which is mod 128 when g ≥ 256.

**Unused modes.** Apply (1) to f_j⊗**1** with j = 2, 3. The tails vanish there, giving n ≡ rΔC, so ΔC ≡ 4 **mod g**. This is stronger than the mod 128 stated at l. 60. On tail modes the analogous equation contains s_j and is correctly not used.

**No division.** No division by the Walsh order 4 or by P occurs. The only inverses are of r (odd) modulo g, and in the direct case of P (odd) modulo g. Both are legitimate.

**B exactness.** |B_E − B_F| ≤ 64 < 128, so B_E = B_F exactly. g ≥ 256 is used precisely here. With g = 128 the difference could be ±64 and the step would fail.

## Item 3. Case analysis — PASS

### Direct case (l. 62–64)

For D₂: X − Z = −2, Y = 0, Z = 4δ_{j2}. So A_E = 4, B_E = 0, and C_E is (t−2)² at mode 2 and 4 at mode 3. Both values are ≡ 4 mod 64.

- **Y_F and X_F − Z_F.** B_F = 0 forces one of X_F − Z_F, Y_F to vanish. A_F ≡ 0 mod 128 with (X−Z)² ≤ 64 and PY² ≤ 16P (P odd) forces both to vanish. So y_F = 0 by inversion, z_F is a sign vector, and X_F = Z_F.
- **Unused modes.** C_F = P²X_F² ≡ 0 mod 32 forces X_F = 0 there.
- **Conclusion.** A sign vector of length 4 has transform either all ±2 or a single ±4. Here it is a single ±4 at mode 0 or 1, the same for x and z. So F = ±Q₀ or ±Q₁. ✓ D₃ follows by symmetry of modes 2 and 3 ✓.
- **"g | 16(P−1)".** This is correct as a necessary condition from ΔC at mode 2: 16P(P−1) ≡ 0 mod g. **Sharpening (not an error):** the full matrix congruence (1), entrywise, requires 2r(t−4)Q₂ ∈ span(Q₀,Q₁) mod g, i.e. **g | 8(P−1)**. Reproduction: at P = 17, g = 256 we have 16(P−1) = 256 ≡ 0, yet `matrix_check.py 17 256` finds no partner for D₂ or D₃. At g = 128 it finds exactly the 4 blocks ±Q₀, ±Q₁. The mode equations are necessary, not sufficient, so the claim is unaffected. In the direct case it is vacuous when g ∤ 8(P−1). Section 1 assumes P ≡ 1 mod 8K, which satisfies both conditions.

### Both blocks free (l. 66–85)

**Parities.** X is always even, and Y + Z is even, so X − Z ≡ Y (mod 2) ✓.
- If both are odd for one block: A ≡ 1 + P ≡ 2 mod 4.
- If both are even: A ≡ 0 mod 4.
- ΔA ≡ 4 mod 8 forces the same parity type for E and F. If both blocks are odd, then ΔA ≡ 0 mod 8. Contradiction ✓.

**Equation (2).** With a = (X−Z)/2 and b = Y/2: |a| + |b| ≤ 4 and |b| ≤ 2 hold, a_E b_E = a_F b_F comes from B equality, and the difference of a² + Pb² is ≡ 1 mod 32 ✓.

**Products.** The possible values of |ab| are 1, 2, 3, 4, with unordered pairs (1,1), (1,2), (1,3), (2,2). (4,1) and (1,4) are excluded by the constraints. So a + b has the same parity on both sides and the difference is even. Contradiction ✓. For product 0 the sums are ≡ 0 or 1 mod 4, so the E sum is ≡ 1 and the F sum ≡ 0. Hence exactly one of a_E, b_E is nonzero and odd, and a_F, b_F are both even ✓.

**Y_F ≠ 0 excluded.** This step uses Parseval implicitly (ΣY² = 4·#{a : y_a ≠ 0} ≤ 16; documentation issue). Y_F ∈ {0, ±4}, at most one nonzero entry, and if one exists then z_F = 0. X_F is then a single ±4 on another index. The F sums are 4P and 4, so the E sums are ≡ 5 mod 8. That forces Pb_E² with |b_E| = 1, giving P ≡ 5 and P ≡ 4P+1 mod 32. Contradiction ✓.

**Unused modes, with y_F = 0.**
- X_F = ±2 would give C_F ≡ 4 mod 16 (since 4 | P−1), hence C_E ≡ 8 mod 16, not a square ✓.
- So X_F is a single ±4, and Z_F is too, since 4 | X_F − Z_F ✓.
- Then C_F ≡ 0 mod 16, C_E ≡ 4 mod 16, and X_E = ±2 everywhere ✓.
- C_E/4 is an odd square ≡ 1 mod 8, so C_F/4 ≡ 0 mod 8 ✓.
- At an unused index carrying X_F, C_F/4 = (±2 + 8k)² ≡ 4 mod 8 ✓. So X_F sits on a tail.

**The three possibilities are exhaustive.**
- **X_F = Z_F:** F = ±Q_j ✓.
- **X_F = −Z_F:** F = ∓F_j⊗(J−2I), whose tail eigenvalue is only t−8. So this exclusion is essential. The E sum is ≡ 17 mod 32 at that index, which forces P ≡ 17 mod 32 (odd a² ∈ {1, 9}). It is ≡ 1 at the other indices, which forces b_E = 0 there. Then Y_E has a single ±2, and inversion gives y_a = ±1/2. Contradiction ✓.
- **Different indices:** the sums are 4 and 4, so P ≡ 5 mod 32 and a_E = 0 at the Z_F index, giving X_E = Z_E = ±2. If that index were unused, C_E/4 = P² ≡ 9 and C_F/4 = 4(P−1)² ≡ 0 mod 16. Contradiction ✓. So Z_F is on the other tail, with eigenvalue ±4(P−1) = ±(t−4) there.

**Verification.**
- `check-redirect.mjs` passes (5120 matches, 64 direct, about 0.7 s).
- My re-implementation `scalar_check.py`, with a different encoding, gives the same 5120/64. It classifies the forced F as 4608 cases of ±Q_j and 512 mixed-tail cases (X on one tail, Z on the other), with 0 violations. The same statement holds with the sharper moduli (A, B mod g/2, C mod g), over all P classes mod g, for g = 256 (9216 matches) and g = 1024 (21504 matches): 0 violations.
- At the matrix level (full congruence (1) mod g = 256, 512), `matrix_check.py` for P = 5, 13, 17, 29, 37 gives 0 violations. The mixed type with |λ| = t−4 actually occurs at P = 5 (128 ordered pairs), so the bound t−4 cannot be raised to t in general.

## Item 4. Positivity and asymptotics — PASS

**Eigenvectors.** v₀ and v₁ are exact eigenvectors of every block in the class (proved in item 1 and checked numerically). Even without this, ‖Fᵀu‖ ≥ |uᵀFu| would suffice.

**First bound.** Take u = v_k/√t on the forced tail k. Then uᵀ(nI − s₀Q₀ − s₁Q₁)u = n − ts_k. Since the Gram block is a sum of positive semidefinite terms including ≥ g−r copies of F², this is ≥ (g−r)(t−4)². Also n − ts_k = δ − t(s_k − h) ≤ δ, using s_k ≥ h. So δ ≥ (g−r)(t−4)² ✓.

**Second bound.** s₀ + s₁ ≥ 2h = 2(n−δ)/t gives δ ≥ 2n/(t+2) ✓.

**Asymptotics.** g − r ≥ 1 gives t ≤ √δ + 4, so 2n ≤ δ(√δ + 6) ✓. With x = √δ, (x+2)³ > x³ + 6x² ≥ 2n, so δ > (2n)^{1/3} − 2 squared, i.e. δ > (2n)^{2/3} − 4(2n)^{1/3} + 4 ✓. In the direct case F² = t² on v_k, so δ ≥ (g−r)t² ✓.

**Where hypotheses enter:**
- s_j ≥ h: the bound n − ts_k ≤ δ.
- Positive sum with ≥ g−r copies: the energy bound.
- g ≥ 256: B exactness.
- m odd: r invertible, and n ≡ 4r.
- P ≡ 1 mod 4: U symmetric, and 4 | P−1 in the mod-16 steps.

## Item 5. Feasibility example (Section 1) — PASS at paper rigor

**Construction.**
- D₂ is a symmetric sign matrix. Q₂Q₀ = Q₀Q₂ = 0 and Q₂Q₁ = 0. Since χ₂(e₁) = 1, R fixes f₂, so RD₂ = D₂R.
- D₂ commutes with the Walsh–Paley types used as L_ν in Young §2.
- T = C(r)D₂ + (I + C(g−1−r))Q₀ still has TTᵀ = αI, with α = rD₂² + (g−r)Q₀².
- H_U(XD₂) = Σ_b H_U^b X ⊗ e_b D₂ = −XD₂H_U, because e_b commutes with D₂ (l. 9 ✓).
- D₂² = 4I + (t−4)Q₂ gives the displayed fixed terms (l. 13). Testing on v₀ gives n − ts₀ ≥ B₀t² ≥ Kt² (l. 15) ✓.
- **Documentation issue:** in Young's Lemma 2 as stated, the L_ν are arbitrary commuting symmetric sign matrices. The redirected version needs them also to commute with D₂. This holds for the matrices actually used in Young §2 but not for the lemma's generality.

**Targets.**
- P ≡ 1 mod 8K makes L = d(P−1)/(8K) an integer. Note d is odd, so 8K | P−1 is genuinely needed.
- D₂ adds dt(t−4) = 16dP(P−1) = 128K·PL on v₂ and nothing on the f_j⊗**1**^⊥ spaces. So the mode-2 constant target falls by PL (l. 17) ✓.
- ρ₀ = −tB₀ replaces −(t−4)d − tB₀ ✓. The other targets are unchanged ✓.

**Substitutions (l. 19–25).**
- With y₂ = M − Px₂ − 4u, the expression y₂ + (P−2)²u + P²z₂ equals M − PL identically ✓.
- z₂ is integral because x₂ ≡ (P−4)u + L ≡ −4u + L (mod P) ✓.
- E ≡ 4(M−u) (mod P), since P+1 ≡ 1, so x₃ ≡ 4M − 4u − (4M−L) − (−4u+L) = 0 ✓. z₃ = x₃/P then gives the j = 3 constant target M ✓.
- Σx = Σy = E is unchanged, so the table still exists ✓.

**Width.** n − ts_j = 4d + 128Ky_j + t²(B_j + 4Kb_j) gives s_j = 32Kx_j − tB_j − 4tKb_j (l. 27) ✓. Also g | s₁ ✓.

**Nonnegativity.** At P ≍ n^{1/3}/g² (the loglog-section scale):
- P³/M ≍ 128/g⁴ → 0.
- tg³/Δ ≍ 64/g³ → 0.
- L = O(g³P/K) = O(gP), while M/P ≍ n^{2/3}/128.

So z₂ ≥ 0, since x₂ ≈ M/P ≫ (P−4)u + L ✓. Also y₂ = 2M/(P+1) + O(P²) > 0, b_j > 0, and the widths lie in the window ✓. At the main-theorem scale Y = n^{1/3}L^{−ε} the same estimates hold.

**Primes.**
- **First prime.** Siegel–Walfisz holds for q ≤ (log x)^A. I fetched the cited notes (Harper, `elementarymethodsnotes2.pdf`) and confirmed the statement there: error O_A(x e^{−c√log x}) for 2 ≤ q ≤ log^A x. Since 8K = L^{o(1)}, it gives ≫ Y/(φ(8K)L) = ≍ Y/(KL) primes P ≡ 1 mod 8K in [Y, cY] ✓.
- **Second prime.** Its class ρ₀ − 1 = −4PB₀ − 1 is odd and ≡ 3 mod 4, so p+1 is a Paley order ✓. Two-thirds-paper §3 counts failing P through pairs (modulus, start), and those counts allow the class to depend on P. So the count O(QY/L⁴) = O(KY/L⁴) still applies. It is o(Y/(KL)) because K² = o(L³) ✓.
- **Joint feasibility.** All choices are jointly feasible. **Documentation issue:** "a fixed proportional interval starting at Y" should be stated to lie inside [Y, 2Y] (e.g. [Y, 1.1Y]). That keeps H ≤ Δ_P/32 and the disjointness N_{P−1} − N_P > 4Δ_P of two-thirds-paper §3.

**Script.** `check-redirect.mjs` (128 instances, P = 7340033 ≡ 1 mod 2¹⁹, prime checked by trial division) verifies these identities exactly: the eight scalar Gram identities, the width formula, n = ht + s₀ + s₁ and nonnegativity. It does not use s₀ = p+1, the residue rule rℓ ≡ (w−c)/4, or the asymptotic regime (it takes M = P⁴ + …). As the note says (l. 95), it is an arithmetic control only.

**Independence.** Failure of the example would not affect the obstruction theorem; the two are logically independent. No failure was found.

## Item 6. Comparison with two-thirds-paper Section 2

**Old statement** (`two-thirds-paper.tex` l. 84–102, "A compulsory contribution").
- Hypotheses: arbitrary t; arbitrary orthogonal sign columns v₀, v₁; arbitrary commuting L_ν; branch ν₂(m) < k/2, so m need not be odd. The Gram formula is dD₀² + B₀Q₀² + B₁Q₁² + … with d ≡ m mod 32K, hence d ≥ 1.
- Conclusion: δ ≥ (t−2)², and δ ≥ Kt² in Young's explicit formula, giving (2n)^{2/3} − O(n^{1/3}).

**What the new statement adds.** It allows **both** low-weight blocks (D₀ and Q₀ in T) to be replaced independently by any blocks of the Walsh–Paley class. It assumes only the congruence (1) and positivity. It shows the barrier persists: F is forced onto a tail with |λ| ≥ t−4, or with |λ| = t when E = D₂ or D₃. The old argument does not apply here: once E ≠ D₀ the Gram formula of Lemma 2 changes. For E = D₂, the d-term moves to the unused direction v₂.

**What it does not cover.**
- n ≡ 0 mod 8 (m even): r is then even and the division by r fails.
- t ≠ 4P, and tails other than Walsh–Paley v_j.
- Blocks outside the four-coordinate Walsh–Paley span, independent choices at higher binary digits, and noncommuting replacements. The note itself states these limits (l. 93).

**The block-level subsection** "Changing the multiplicities" (l. 104–110, n ≡ 4 mod 8) allows arbitrary multiplicities with Young's fixed block types and argues per block row. The new statement fixes the two weights but changes the types. They are complementary.

**Containment.** Neither contains the other. Specialized to Young's actual (E, F) = (D₀, Q₀), the new theorem gives δ ≥ (g−r)t² from the F-term. The old one gives d(t−2)² + B₀t² ≥ Kt². The old bound is stronger in its constant, but both give the same leading term (2n)^{2/3}.

## Classification of findings

**Errors:** none found.

**Gaps:** none that break a step.

**Missing hypotheses:** none in the theorem as posed. All are stated (m odd, g ≥ 256, P ≡ 1 mod 4 prime, s_j ≥ h, ≥ g−r copies of F²). Section 1 implicitly restricts Young's L_ν to blocks that commute with D₂ (true for those used).

**Documentation issues:**
- (a) l. 60: the |B| ≤ 32 justification needs (4+|Z|)(4−|Z|).
- (b) l. 75: Parseval is used implicitly.
- (c) l. 64 and l. 77: "y_F = 0 ⇒ z_F is a sign vector" is implicit.
- (d) l. 60 states mod 128 where mod g holds for C.
- (e) l. 64: g | 16(P−1) is necessary but not sharp. The matrix congruence needs g | 8(P−1), as the P = 17, g = 256 reproduction shows.
- (f) l. 29: the first-prime interval should be stated inside [Y, 2Y].
- (g) l. 93: "a new approach must change the two low weights, their spatial algebra or the Gram decomposition" is slightly broader than proved. Other levers outside the theorem are m even, t ≠ 4P, and different tails, although the next sentence lists most of these limits.
- (h) The relative links on l. 3 point outside the audit folder (resolved by the brief).

## Reproduction

- `node check-redirect.mjs`: passes (5120, 64; 128 scalar controls).
- `node young-low-mask-check.mjs`: runs (about 16 s), output consistent.
- `<venv>/bin/python <scratch>/barrier/matrix_check.py P g…`, run for P ∈ {5, 13, 17, 29, 37}, g ∈ {256, 512} (plus controls at g = 32, 64, 128): explicit matrices, full congruence (1), 0 violations.
- `<venv>/bin/python <scratch>/barrier/scalar_check.py`: independent enumeration at mod 128, and at g = 256 and g = 1024 with the sharper moduli; 0 violations.

The computations verify the finite congruence claims only. The asymptotic inputs (Siegel–Walfisz, Koukoulopoulos) were checked by reading the cited statements, not by computation.
