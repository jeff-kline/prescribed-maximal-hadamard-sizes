# Core examination: the dropped-group base at n = 4m, m odd

Examiner: one cold pass over the supplied materials only (`audit/inputs/core/`). I examined the candidate proof. I did not try to improve it.

## Verdict

**Overall: PASS, conditional on two imported inputs.** I reconstructed the base in one notation and checked every step listed in the question. I found no error, no gap and no missing hypothesis in the supplied argument. The two conditions are inputs I could not recheck from what was supplied:

- **(C1)** The width-32 seed certificate for the pair (8,19). `spectrum.md` cites `certificates.json` and `check.mjs`, which were not supplied. The logic around the certificate is sound: the lifting argument, the passage from rational to real kernel sums, and the coin argument. The finite fact itself, that no sign vector lies in ker A₈ + ker B₁₉, is unverified here.
- **(C2)** Kolpakov's packets and Hadamard orders at multiples of W, and the slow factor of two-thirds §8. These are imported through the two-thirds paper (§3, §8). Kolpakov's paper was not supplied.

| Item | Verdict |
|---|---|
| 1. Uniform prime supply | PASS |
| 2. Changes in reflection.md §1 (θ, ℓ, A, D) | PASS |
| 3. Split lists, pivot tables, one-sided and two-interval injectivity | PASS |
| 4. Tail widths and the Gram identity | PASS |
| 5. Projection gap (1) and the two energy arguments | PASS, conditional on (C1) |
| 6. Maximality with a fixed small fraction of groups dropped, uniform constants | PASS (one documentation slip) |

**First gap:** none found. The parameter choices are jointly feasible (§8 below).

## 0. Reconstruction in one notation

The notation below follows Young's notation where it conflicts with the notes.

- n = 4m with m odd. g = 2^k is the slow factor (two-thirds §8, or §3), K = g², and g = L^{o(1)} with L = log n. Also 32W | g eventually, because k = W² (or k = ⌈√(W log log n)⌉) is much larger than log₂(32W).
- First prime: P ≡ 1 (mod 4), P ≍ n^{1/3}/g², gcd(P, m) = 1. Set t = 4P, N = n/(t+2), Δ = n/t².
- Residue data (reflection §1). Write m = gw + r with r odd, 1 ≤ r < g. Take θ ∈ {1,2,3,4} with θ ≡ w (mod 4). Take ℓ with rℓ ≡ (w−θ)/4 (mod 8g), ℓ ≡ 0 (mod 3) and 8g ≤ ℓ < 32g. Set 𝒜 := 1+4ℓg and 𝒟 := 𝒜r + gθ. This 𝒟 is the multiplicity of Young's D = Q₀ − 2I_t = J_t − 2I_t. Young's other two coefficients are B₀ = 𝒜(g−r) + gc₀ + K and B₁ = gc₁. Finally M = (m−𝒟)/(32K) and ρ₀ = −(t−4)𝒟 − tB₀, ρ₁ = −tB₁.
- Second prime: p ≡ ρ₀ − 1 (mod 16K), p ∈ (N, N+Δ/8]. Then s₀ = p+1, and s₁ ∈ [N, N+Δ/4] is taken in the upper half of the interval, with s₁ ≡ 32Kx₁ + ρ₁ (mod 4tK).
- Core S has order th, with h = 2qK and q = 1 + 2(ℓ + Σl_ν). Block indices are (outer mod 2q, middle, inner). Young (eq. (array)) gives S = I_{2q}⊗Z + Σ_U U⊗H_U⊗V_U, with U ∈ {f−f*, z^q(f+f*), z^q}. Here z is the 2q-cycle with one negative wrap, so z^{2q} = −I.
- Paley types are L_{ij}^± = F_i⊗U_P ± F_j⊗I_P. The Walsh modes are f_j ⊗ ℝ^P. V is the span of v₀, v₁ in each block. Π = I_h⊗(I − (Q₀+Q₁)/t) subtracts the mean on each half (2P entries).
- The array H: drop the first l block rows (outer index most significant), 1 ≤ l ≤ c₀′h. Keep tail 0 (B₀ := surviving rows of P₀). Replace tail 1 by B₁⊗v₁, where B₁ is an (h−l)×s₁ array built from the seeds (8,19) and full Walsh groups along a Hadamard basis of order s₁/32. The deficit is s₀ + s₁ + 4Pl.

## 1. Uniform prime supply: PASS

**Second prime** (two-thirds §3; prime-quarter "Counting"; mixed-primes §5).

I fetched Koukoulopoulos (IJNT 2015) and read Theorem 1.3. It says: fix ε. For x ≥ h ≥ 2 and 1 ≤ Q² ≤ h/x^{1/15+ε}, the number of pairs (q, n), q ≤ Q, n ≤ x, for which **every** reduced class a mod q has Σ_{n<p≤n+h, p≡a} log p ≥ ch/φ(q) is Qx + O_{ε,A}(Qx/(log x)^A).

- Because the theorem counts pairs that fail in *any* reduced class, it does not matter that the class ρ₀ − 1 mod 16K varies with P (through t mod 4K).
- The class is reduced because 4 | ρ₀, so ρ₀ − 1 is odd.
- Parameters: on a dyadic range [Y, 2Y) with Y ≍ n^{1/3}/g², take X = ⌈n/Y⌉ ≍ n^{2/3}g² and H = ⌊n/(2048Y²)⌋ ≍ n^{1/3}g⁴. Then H/X^{1/2} ≍ g³ → ∞, and Q² = 256g⁴ ≤ H/X^{1/15+1/10}. The two-thirds paper uses ε = 1/10; prime-quarter's "Q² ≤ H/X^{1/6}" is the same exponent.
- The windows (N_P, N_P+Δ_P/8] are disjoint for distinct P, since N_{P−1} − N_P = 4n/(16P²−4) > 4Δ_P.
- Each window has length at least 4H, so a failed window contains at least 3H − 1 integer starts u ≤ X that fail.
- Hence the number of failed P is O(QX/(HL⁴)) = O(g²Y/L⁴) = o(Y/L).
- The prime number theorem mod 4 gives ≫ Y/L primes P ≡ 1 (mod 4) in [Y, 2Y).
- At most 3 primes of size ≥ n^{1/3−o(1)} divide m. (Prime-quarter's "at most 12" is for P ≫ n^{1/12}.)
- The constants depend only on (ε, A) = (1/10, 4), so they are uniform in n.
- p ≡ 3 (mod 4) holds automatically, so s₀ = p+1 is a Paley order.

## 2. reflection.md §1 residue changes: PASS

- **θ in place of Young's c.** Young (§3, "The residue of m", v = 0) has c = w mod 4 ∈ {0,…,3}. The only change is c = 0 → θ = 4, which uses bit 2. The runs for c₀, c₁ therefore start at bit 3, and c₀ also takes the bits of {0,1,2} that θ leaves unused. So θ + c₀ + c₁ = g − 1 with disjoint bits, as Young's partition of the support of Y = XD + X₀Q₀ + X₁Q₁ requires. Each run has length about (k−3)/2, which is much larger than the o(k) skew shifts, so Young's anticommuting families still fit.
- **ℓ.** r is odd, so it is invertible mod 8g. CRT with mod 3 fixes ℓ mod 24g, and [8g, 32g) has length 24g, so there is exactly one solution.
- **32K | m − 𝒟.** m − 𝒟 = g(w − θ − 4ℓr), and 8g | (w−θ)/4 − ℓr.
- **gcd(𝒟, 𝒜) = 1.** 𝒟 ≡ gθ (mod 𝒜). 𝒜 is odd, so gcd(g, 𝒜) = 1. For θ = 3, 𝒜 ≡ 1 (mod 3) because 3 | ℓ. The note's reason ("A is odd and 1 mod 3") is correct.
- **Gram identity.** 𝒜α + gβ + KQ₀² = 𝒟D² + B₀Q₀² + B₁Q₁², as in Young's last display of §3.
- **Sizes.** 𝒟, B₀, B₁ < 200g³ (ℓ < 32g instead of 8g changes only constants), and g | B₁.
- **Size conditions.** With P ≤ Cn^{1/3}/g² and M ≈ n/(128g²): P³/M = O(g⁻⁴); tg³/Δ = 64P³g³/n = O(g⁻³); Δ/(tK) = n/(64P³g²) ≍ g⁴ → ∞; KP/Δ = O(g⁻⁴).
- **Width display** (two-thirds §4, "Keeping the unused choices"). 32Kx_j + ρ_j = n/t − 𝒟/P + O(KP + tg³) = n/t + o(Δ). So b_j > 0 and the step 4tK = o(Δ).
- **Numerical check.** I tested 10500 random cases with 5 ≤ k ≤ 11 and m between 10³g³ and 10⁶g³. In every case there was exactly one ℓ, 32K | m−𝒟, gcd(𝒟, 𝒜) = 1, the bits were disjoint with θ + c₀ + c₁ = g−1, and the bounds were O(g³). Script: `<scratch>/core/residue_check.py`. Cases with m < 𝒟 are irrelevant, since m ≫ g³.

## 3. Split lists and pivots: PASS

**Pivot table.** I checked the pivot table (prime-quarter "Core layout" table; reflection §1 table) directly.

- On mode 0: L₁₂ = 0 and L₀₂ = 4U.
- On mode 1: L₀₃ = 0 and L₁₃ = 4U.
- On mode 2: L₃₃ = 0 and L₃₂ = 4I.
- On mode 3: L₂₂ = 0 and L₂₃ = 4I.
- On mode j, R acts as (−1)^j. So the inner factor of a pivot is H_U^{j mod 2} ⊗ W_k, which has Gram KI and determinant a power of 2, and is therefore invertible mod odd m.
- On the zero-sum module, U² = PI, which is invertible exactly when gcd(P, m) = 1 (the hypothesis enters here). The mode decomposition and the zero-sum/constant split are direct summands mod m because 4P is a unit.
- All eight types lie in columns 2 and 3. Prime-quarter's allocation of ⌊M/(10P)⌋ per cell is feasible: rows need 0.2M/P ≤ x_i ∼ M/P and columns need 0.4M/P ≤ y_j ∼ 2M/P. Since q ≈ 16M/P, each of the eight lists has length ≳ q/160.

**Composite m.** On the zero-sum module, Πb ∈ ℤ[1/(2P)] and nΠx ∈ mℤ[1/P], so everything reduces mod m when gcd(2P, m) = 1. The triangular and two-interval arguments use only invertibility of the diagonal pivots over ℤ/m. Neither needs m to be prime.

**Isolation of supports.** Every residue mod 2q other than 0 and q is ±e or q±e for exactly one positive offset e (Young §3, "Disjoint skew matrices"). So reordering the lists and splitting them, with separate Kolpakov words per part including the singleton, keeps the partition and Σff*. The list count grows by a bounded amount, still o(k) shifts.

**One-sided version** (prime-quarter, "The core of a possible extra row").

- Rows: outer [0, a). Columns: outer [u, u+a). The entry at (i, j) has difference u + j − i.
- Below the diagonal the differences lie in (u−a, u), all on the zero list. This needs a zero list of length ≥ a−1, true since a ≤ 2c₀q + 1 ≪ q/160.
- On the diagonal is the pivot.
- The submatrix is block upper triangular with invertible diagonal, so its transpose is injective. Correct.

**Two-sided version** (reflection §1, "Two intervals").

Write Ω = [0,a) ∪ [q,q+a) and S = Σ_δ z^δ⊗C_δ, so S^T = Σ z^{−δ}⊗C_δ^T. Restrict the output to Ω−u. Only differences δ with δ−u ∈ Ω−Ω = (−a,a) ∪ (q−a,q+a) can contribute. Given the gap radius ηq > a on both sides of the singleton, only δ = u (coefficient M₁) and δ = u+q (coefficient M₂) are nonzero. Since z^{−q}Ω = Ω up to sign, undoing z^{−u} gives

(I⊗M₁^T + z^{−q}⊗M₂^T)v = 0.

The output on Ω+u uses δ = −u (coefficient −M₁, from −f*) and δ = q−u (coefficient +M₂). It gives

(−I⊗M₁^T + z^{−q}⊗M₂^T)v = 0.

Subtracting gives 2M₁^T v = 0, so v = 0. Both displayed equations and the subtraction are correct, with (z^q)^T = z^{−q}.

The note's claim that Ω+u and Ω−u are disjoint is not needed, but it is harmless.

Toy check (`<scratch>/core/two_interval_toy.py`): random nega-cyclic block matrices with q ∈ {41, 53, 61}, a zero gap of radius a+1 around u, and random invertible M₁, M₂.

- With both equations the restricted map was injective mod 3, 5 and 7 in all three cases.
- With the equation on Ω−u alone it failed mod 3 (q = 53) and mod 5 (q = 61). This confirms the note's remark that both equations are needed.

## 4. Widths and Gram identity: PASS

- SS^T = I_h⊗(nI − s₀Q₀ − s₁Q₁) is Young's (target). S commutes with the right-hand side because its blocks lie in the commutative algebra generated by I, R, Q₀, Q₁ and the L_ν. The right-hand side is positive definite (n − ts_j > 0). So S^TS = S^{−1}(SS^T)S = SS^T.
- Π = I⊗(I − (Q₀+Q₁)/t) lies in the same algebra, so it commutes with S and S^T.
- s_j ∈ [N, N+Δ/4] and h ∈ [N − O(Δ/t), N], so s_j/h = 1 + O(1/P).
- s₀ + s₁ ≈ n/(2P) ≍ n^{2/3}g² = o(n^{2/3}L^ε).
- T_j is integral because each block eigenvalue on v_j is a sum of t signs, hence even.
- T_jT_j^T = T_j^TT_j = (λ_j/4)I, where λ_j/4 = m − Ps_j is odd.
- 4 | s_j: s₀ = p+1 with p ≡ 3 (mod 4), and g | s₁.

## 5. Projection gap and energy arguments: PASS, conditional on (C1)

**Projection gap (1).**

- (U∩V)^⊥ = U^⊥ + V^⊥, so E^⊥ = ker A + ker B.
- A sign vector in the real sum lies in the rational sum, because the sum is defined over ℚ.
- The lifting in spectrum.md ("Lifting") is correct. Cramer's rule on 32 rows that are independent mod p gives a rational relation that reduces to the modular one, so the lifted vector lies in E and reduces to u mod p.
- The span of B₁ contains E⊗ℝ^{s₁/32}, because every group uses A₈, B₁₉ or W₃₂.
- So ‖proj y‖² ≥ βs₁/32 and ‖B₁y‖² = s₁‖proj y‖² ≥ (β/32)s₁².
- The coin step: 126 ≤ d′ = s₁ − h + l ≤ 19s₁/32 − 180, with i ∈ [0,18] and i + j ≤ s₁/32. s₁/32 is a Hadamard order because W | s₁/32 (C2).
- **Not verified:** the finite certificate itself (C1).

**Variance step.**

- Two original core rows in the same half differ in n/2 positions, because their tails agree. So differences of entries of b are ≡ 0 (mod 4), and ≡ 0 (mod m) by injectivity. Hence they are multiples of n.
- ‖Πb‖² = n‖Πx‖² ≤ nth < n².
- In units of n: a range of 2 costs at least 2; two levels with split j | L−j cost j(L−j)/L, which is at least 1 unless j = 1, since L = 2P ≥ 4; and two nonconstant halves cost at least 2(L−1)/L > 1.
- So Πb = 0, or Πb = ±nΠe_i with i an omitted row.

**One exception** (prime-quarter, "Neither possibility extends").

- Every Paley half-row contains both signs: for fixed β the row is ±χ(p−p′), and R only swaps the halves. So v = 0 on the Paley block columns of row i. Since S is a full sign matrix, the rest is at most O(1/P) + o(1) of the h block columns.
- |a₁| ≤ 2.
- On R, SS^Te_i vanishes, so B₁y₁ = −2(T₁a₁)_R.
- ‖B₁y₁‖² ≤ λ₁‖a₁‖² = o(h²) (or O(h²/P_*) uniformly), which contradicts (1). Correct.

**No exception.**

- (B_jy_j)/2 has constant parity because 4 | s_j.
- Mod 2, T_j is orthogonal and T_j^T1 ≡ 1, so a_j ≡ c_j·1 + T_j^Te with e supported on I. So a_j has constant parity off the columns touched by the omitted rows.
- The touched set has size at most K(#intervals · a + |supp|). The number of intervals is bounded: only the column-j Paley lists, the ℓ-list, the b_j lists, 0 and q act on v_j. The J-type lists vanish on v₀, v₁ because z₀ = z₁ = 0 and F₂, F₃ kill f₀, f₁, so the notes' count overestimates. The touched set is o(h), or O(c₀ + 1/P_*)h.
- One j has c_j = 1.
- 4‖(T_ja_j)_I‖² ≤ λ_j|C|, where C is the touched set (operator norm √(λ_j/4)).
- So s_j² ≥ ‖B_jy_j‖² ≥ λ_j(h − 2|C|) ≥ (13/8 − o(1))h², a contradiction. Correct.

## 6. Uniformity with l ≤ c₀′h (mixed-primes §1): PASS

All margins are explicit with absolute constants:

- β comes from fixed seeds.
- The gap fraction is about 1/160 of q, so η ≈ 1/320 less an endpoint margin, and c₀′ < η/2.
- λ_j ≥ 13N/8 for every t ≥ 4 (two-thirds §5).
- s_j/h = 1 + O(1/P_*).
- The one-exception bound O(1/P_*)h² < γs₁² for P_* large.
- The no-exception bound (13/8 − O(c₀ + 1/P_*))h² > (1 + O(1/P_*))h².
- d′ ≤ 19s₁/32 − 180 requires c₀ < 0.59.

For the base (P ≍ n^{1/3}/g²) all these hold with room to spare.

**Documentation slip.** The sentence "Equivalently, failure of uniform constants would give a sequence with P → ∞ and l/h → 0 contradicting the third pass" is not an equivalence: a failing sequence could have P bounded or l/h bounded below. It carries no weight, because the explicit estimates just before it prove the claim.

## 7. Where each hypothesis enters

| Hypothesis | Where it is used |
|---|---|
| m odd | r odd (ℓ solvable); λ_j/4 odd (parity step); lcm(4, m) = n (variance step); Walsh basis invertible mod m |
| gcd(P, m) = 1 | U invertible on the zero-sum module mod m; Π defined mod m. Mixed-primes §1 gives a variant without it; that variant was not needed here and not examined in depth |
| P ≡ 1 (mod 4) | Young's Paley/Walsh layout; p ≡ 3 (mod 4) from 4 \| ρ₀ |
| P³ = o(M), tg³ = o(Δ) | Nonnegative multiplicities; widths in [N, N+Δ/4]; b_j > 0 |
| Koukoulopoulos Thm 1.3 | Second prime in short windows |
| Seeds (C1) | Inequality (1) only, used in the one-exception case |
| Kolpakov (C2) | o(k) words per list; s₁/32 is a Hadamard order |

## 8. Joint feasibility

- P ≍ n^{1/3}/g² with all side conditions (§1).
- ℓ ∈ [8g, 32g) is unique (§2).
- Each of the eight cells is ≳ q/160; four triples with gap radius ηq fit inside (q−1)/2 offsets.
- a = ⌈l/K⌉ ≤ 2c₀′q + 1 < ηq.
- s₁ in the upper half, since the step 4tK = o(Δ); s₁ − h ≥ Δ/8 → ∞.
- 126 ≤ d′ ≤ 19s₁/32 − 180.
- 32W | g.

No two choices conflict.

## 9. Documentation issues (not errors)

1. Symbol clashes: 𝒟 = 𝒜r + gθ (reflection's "D") against Young's D = Q₀ − 2I and the two-thirds power of two D. "A" means 𝒜, Young's C(r) and the array. B₀, B₁ mean Young's coefficients and also prime-quarter's tail arrays. ℓ and l are visually close.
2. "Outer-first order" must mean that the outer index is most significant. Otherwise I would not lie in one outer interval.
3. The non-Paley count O(g + P + M/P²) and "O(q/P_*)" for the supports of T_j are overestimates (see §5). This is harmless.
4. Prime-quarter quotes the Koukoulopoulos condition as Q² ≤ H/X^{1/6}, while the theorem's condition is h/x^{1/15+ε}. The quoted form is stronger, so it is harmless.
5. Reflection §1 says only "pass 3 … dyadic supply" for the prime count at P ≍ n^{1/3}/g². The supply is valid (§1 above), but the note does not restate it.

## 10. Out of scope or not checked

- reflection.md §§2–6 (reflections, events, mixing).
- partial-basis.md (not supplied; not needed at odd quarters).
- certificates.json and check.mjs (C1).
- Kolpakov's paper (C2).
