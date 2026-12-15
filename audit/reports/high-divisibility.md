# Examination report: partial-basis.md (lengths divisible by 128)

Examiner: one cold examiner working alone, 2026-12-15. Inputs, all in `audit/inputs/high-divisibility/`: `partial-basis.md` (the note), `spectrum.md`, `two-thirds-paper.tex` (cited as TT), `young-v1.tex` (cited as Y). External sources fetched: Kolpakov, hexagon 2612.00445 v2 and v3 (PDF text), and Koukoulopoulos, "Primes in short arithmetic progressions" (PDF text). As instructed, the seed-pair certificate (no ±1 vector in ker_Q C_8 + ker_Q C_19) is taken as given. Line numbers refer to `partial-basis.md` unless stated otherwise.

## Overall verdict: PASS (conditional on the stated inputs)

The claim holds: there is an absolute c > 0 such that, for each fixed ε > 0 and every sufficiently large n with 128 | n, every integer d with n^{2/3}(log n)^ε ≤ d ≤ cn is the deficit of a maximal partial Hadamard matrix of length n. I found no error, no gap and no missing hypothesis. The conditions are:
(i) the seed-pair certificate (reviewed elsewhere);
(ii) the facts imported from TT Sections 3–5 and 8 and from Y Sections 2–3, which I checked against the supplied texts and which still hold over the note's wider range of P;
(iii) Kolpakov v2, Lemma 5, eq. (2) and the direct-sum remark, checked against the PDF;
(iv) Koukoulopoulos, Theorem 1.3, whose hypotheses I checked against the PDF.

The remaining issues concern documentation and terseness only (listed at the end). The Hadamard matrix of order n/32 is not assumed: when D ≥ 8W it is constructed from Kolpakov, and when D < 8W no matrix of that order is used.

Verdicts by item: 1 PASS, 2 PASS, 3 PASS, 4 PASS, 5 PASS, 6 PASS.

## Item 1. The two divisibility regimes: PASS

**Setup (l.21).** D = 2^{ν₂(n/4)} and w = n/D = 4m with m odd. 128 | n gives 32 | D, so J = D/32 is a power of two, possibly 1. Hypothesis 128 | n enters only here, and it is essential to the W₃₂ factor in Section 3.

**Regime D ≥ 8W (l.21, l.94).** D and W are powers of two, so W | D/8. Also n/32 = (D/8)·m, so W | n/32.
- Kolpakov v2, eq. (2) bounds F(t) = O(3^{log* t}), where 2^{F(t)} is a width at which every 1 ≤ n′ < 2^t has an exact packet. Kolpakov v2 p. 2 says "Direct sums of copies of a packet raise its width to any larger power of two". So TT's enlarged W (TT Sec. 8, l.244) still carries exact packets of every length up to n.
- Kolpakov Lemma 5 says "A packet of length a and width k gives a real Hadamard matrix of order ka". With a = n/(32W) this gives a Hadamard matrix of order n/32, which is exactly what spectrum.md needs: hypothesis "a Hadamard matrix of order h ≥ 16, n = 32h".
- v3 has the same numbering: Lemma 5, eq. (2) and the direct-sum sentence at the same places. Only the version label differs.

spectrum.md then gives every d with 22 ≤ d ≤ 19n/32 − 180, since the range of d needs only the (8,19) pair for d ≥ 126. I rechecked its Kronecker argument. An extra row X (32 × h) satisfies C_i X w_iᵀ = 0, and hX = Σ_i (X w_iᵀ) w_i, so every column of X lies in Σ_i ker C_i = ker C_8 + ker C_19. The coin count also holds: 19(i+j) = d + 11i ≤ d + 198 ≤ 19h + 18. With c < 1/4 (l.94) the target interval lies inside [22, 19n/32 − 180] for large n.

**Regime D < 8W.** Sections 1–4, examined below. D < 8W enters only through D = (log n)^{o(1)} in the size estimates P³/M = O(DK/g⁶) and tg³/Δ = O(D/g³) (l.86).

## Item 2. Section 1: shared good columns: PASS

- **Reordering (l.35).** Y l.209–216 translates the words to consecutive intervals that partition 1..(q−1)/2. The skew identity (Y eq. skew) is invariant under translation, since (z^s f)(z^s f)* = ff*. The support partition {0, q} ∪ {±a, q±a : 1 ≤ a ≤ (q−1)/2} of Z/2q (q odd) does not depend on which list occupies which interval. Putting 𝒰_* and the non-Paley lists first is therefore free. Correct.
- **Outer differences (l.37–40).** S = I_{2q}⊗Z + Σ_U U⊗H_U⊗V_U (Y eq. array). Every entry of Z, and every entry of V_U = T (𝒰_*) and of V_U = W_kQ₀ (z^q), is a signed copy of D, Q₀, Q₁, possibly times R, so it is non-Paley. Lists ν give entries ±L_ν or ±RL_ν.
  - Non-Paley types: F_j⊗(J−2I) (2u₂ copies), F_j⊗J (2z₂, 2z₃) and Q_j = F_j⊗J (b₀, b₁), together with the residue list (length ℓ < 8g).
  - Sign words have no zero coefficients and s ≥ 1, so each word at offset a occupies exactly ±a and q±a.
  - The entries of H_U are ±I, ±R and those of W_k are ±1, all nonzero. Hence each K×K group at an outer position is entirely Paley or entirely non-Paley.
  - The claimed set [−L₀,L₀] ∪ (q+[−L₀,L₀]) is correct, and it is symmetric under negation.
- **Size of L₀ (l.41).**
  - L₀ = ℓ + 2u + 2z₂ + 2z₃ + b₀ + b₁, with ℓ < 8g, u ≤ P and z_j = M/P² + O(1).
  - b_j = O(w/(t³K)) = O(M/P³). The displayed O(g + P + M/P²) leaves b_j out, but b_j is dominated by M/P².
  - q = 1 + 2(ℓ + Σ l_ν) ≈ 16M/P, so L₀/q ≈ 1/(4P) + O(gP/M + P²/M).
  - The alternative route is also correct. Each block row has 4L₀+2 non-Paley groups of K blocks. TT Sec. 6 (l.180, with n → w) gives (4L₀+2)K ≤ 4w/(t−8)². Then L₀/q ≤ (1/(2P))(t/(t−8))²(1+o(1)) = O(1/P).
- **Selection (l.43).** ⌊2q/256⌋ consecutive outer rows with all K inner block rows give |I| = ⌊2q/256⌋K ≥ h/256 − K ≥ h/300 for large q (q ≍ M/P → ∞). Fixing (α,p) = (0,0) is legitimate: R = R₄⊗I_P permutes only the Walsh index, and RL = LR in the commutative algebra.
- **Good columns (l.43).** The excluded outer columns are the union over the window of i − E: two intervals of length ⌊2q/256⌋ + 2L₀ + 1. The excluded fraction is at most 2/256 + 2L₀/q + 1/q.
  - Numerically, 2/256 = 0.0078. With route 2 the fraction is ≤ 0.01 once P ≳ 500. With route 1 (L₀/q ≈ 1/(4P)) it suffices that P ≳ 230. Checked in the scratch script `<scratch>/high-divisibility/checks.py`.
  - c ≤ 10⁻⁶ forces P ≥ 5·10⁵, so this threshold is met.
  - Good coordinates: 0.99h·t = 0.99(w − s₀ − s₁) ≥ 0.98w, since th/w = 1 − 2/(t+2) − O(1/t²).

## Item 3. Section 2: control of a sign vector: PASS

- **Az = 0 (l.47–51).** ⟨z, r_j⟩ = ⟨x,r_j⟩ − c_j w = 0, and z is orthogonal to the unselected rows. Correct.
- **z on runs.** Az = 0 gives S z_core ∈ V = ⊕_j ℝ^h⊗v_j. S preserves V and V^⊥, and it is nonsingular because SSᵀ = I⊗(wI − s₀Q₀ − s₁Q₁) has eigenvalues w, λ₀, λ₁ > 0. Hence z_core = a₀⊗v₀ + a₁⊗v₁. Since v_j = f_j⊗1_P, z is constant on each run (block column β, Walsh index γ, u ∈ F_P).
- **Odd denominators (l.53).** Take a common unselected row e. Then ⟨x,r_i⟩ ≡ ⟨x,e⟩ + ⟨r_i,e⟩ − w ≡ 0 (mod 4), so c_i ∈ (4m)⁻¹·4ℤ has odd denominator. This uses m odd. All z_u ≡ 1 − Σc_i in ℤ₍₂₎/2.
- **Form a + bχ(−u).** In a Paley block (F_i⊗U ± F_j⊗I, possibly with R and a sign, including i = j), row (α,0) at column (β,u), u ≠ 0, equals ±χ(0−u). The common p = 0 makes Σc_i r_i = bχ(−u) on the run outside u = 0. χ takes both values there (P ≥ 3), so a ∈ {−1,0,1}. Together with the common residue mod 2 this gives the dichotomy: the good entries of z are all 0 or all ±1. No character-sum estimate is needed, as claimed. Correct.
- **Sign case (l.55–65).**
  - ‖z‖² ≥ 0.98w and w = ‖z‖² + wΣc_i², so Σc_i² ≤ 0.02.
  - The tail of r_i in block row β_i is ±P_j[β_i,:], with distinct block rows, so ‖z_j‖ ≤ √s_j(1+√0.02).
  - Parity: a₀ ± a₁ odd ⇒ a_j ∈ ℤ₍₂₎. P_j z_j has even entries, congruent mod 4, since rows differ in s_j/2 positions and 4 | s_j. T_j is invertible mod 2 because λ_j/4 = m − Ps_j is odd, and T_j1 ≡ 1 mod 2. Hence a_j has constant parity.
  - On good blocks exactly one of a₀(β), a₁(β) is ±1 and the other is 0, so a single j is odd everywhere and ‖a_j‖² ≥ 0.99h.
  - Since T_jᵀT_j = (λ_j/4)I, λ_j‖a_j‖² = ‖P_j z_j‖² ≤ s_j‖z_j‖² ≤ s_j²(1+√0.02)².
- **Bounds (l.30).** With s_j ∈ [N, N + w/(4t²)]:
  - s_j/N ≤ 1 + (t+2)/(4t²);
  - h ≥ N − Δ/(2t) − 1/t;
  - λ_j ≥ 2N − w/(4t) = N(1.75 − 1/(2t)).
  - Hence s_j ≤ 1.01N, h ≥ 0.99N and λ_j ≥ 1.625N once t ≥ 26.
- **Final inequality.** 1.625·0.99² = 1.5927 > 1.0201·1.3028 = 1.3290 (script). Contradiction, so z = 0 on every good column. Correct.

## Item 4. Section 3: mixing without a full basis: PASS

- **Orthogonality.** ⟨c⊗b_l⊗r, c′⊗b_{l′}⊗r′⟩ factors. Different slots give 0 through b_l or r. Within a slot the rows of C_{li} are orthogonal. Starting deficit d₀ = D(s₀+s₁). Correct.
- **Slices (l.71).** An extra row X (32×J×w) is orthogonal to W₃₂-row⊗b_l⊗ρ for all l and every unselected ρ. Inverting W₃₂ and W_J shows that each slice X_{a,b,:} is a sign vector of length w orthogonal to every unselected row. Section 2 applies, with c_i = C_i(a,b).
- **Columns of C_i (l.73–76).** Orthogonality to C_{li}-rows⊗b_l⊗r_i gives C_{li}C_i b_lᵀ = 0, for every l (with C_{li} = W₃₂ on unchanged slots, so that C_i b_lᵀ = 0 there). From C_i = J⁻¹Σ_l (C_i b_lᵀ) b_l, every column lies in ker C_8 + ker C_19 (the Walsh kernel is 0). So X_{:,b,u} = Σ_i r_i(u)C_i(:,b), a ±1 vector, lies in the rational kernel sum, which contradicts the certificate.
- **No full basis.** Only W₃₂ and W_J are used, both Sylvester. No basis of order n/32 enters. The argument needs the two fixed seed arrays to be the same in every slot, which the note says ("either of the two compatible seeds").
- **Coin count (l.78).** 8(a+b) ≤ e, so a+b ≤ J|I| whenever e ≤ 8J|I|. A brute-force check of every e ∈ [126, 8S] for S = 16..399 found no failure.

## Item 5. Section 4: targeting: PASS

- **Parameters.** ρ = 10⁻⁵, Y = (1+ρ)n/(2d) ∈ [(1+ρ)/(2c), (1+ρ)n^{1/3}/(2g²)], P ∈ [Y, (1+ρ)Y], P ≡ 1 (mod 4).
- **Size estimates (l.86).**
  - P³/M ≈ 128KDP³/n = O(DK/g⁶) = O(D/g⁴) → 0, and tg³t²/w = O(D/g³) → 0.
  - With these, TT Sec. 4 goes through for every P in the range, including bounded large P:
    - y_j ≥ 0;
    - x₂, x₃ = M(P−1)/(P(P+1)) + O(P) > (P−4)u, so z_j ≥ 0;
    - Δ/4 ≥ 4tK, because w ≥ 1024P³K;
    - 32Kx_j + ρ_j = w/t + o(Δ);
    - w/t − N = (2t/(t+2))Δ > Δ/4, so b_j > 0;
    - every multiplicity is ≤ 4m.
  - The explicit forms in l.86 are correct.
- **Second prime (l.88).** Koukoulopoulos Thm 1.3 (PDF p. 3), verbatim hypotheses: "Fix ε and consider x ≥ h ≥ 2 and 1 ≤ Q² ≤ h/x^{1/15+ε}". The conclusion counts pairs (q,n) with q ≤ Q and n ≤ x. All but O(Qx/(log x)^A) of them have Σ log p ≥ ch/φ(q) for every reduced class.
  - With ε = 1/10 and A = 4 the condition reads Q² ≤ H/X^{1/6}.
  - H/X^{1/6} ≳ w^{2/9} g^{11/3}/D^{11/18}, which is much larger than Q² = 256g⁴ uniformly in Y. Also X ≥ H ≥ 2.
  - Starts u ≤ X match the theorem, because N_P + Δ_P/8 ≲ w/(4Y) < X.
  - The window Δ_P/8 ≥ 16H/(1+ρ)², so a failed P yields ≫ H bad starts at q = Q. The windows for distinct P are disjoint, since N_P − N_{P+1} ≈ 4Δ_P.
  - Failures: O(QY/(log X)^4). Successes: ≥ c′ρY/log Y. The ratio tends to 0 uniformly for Y ≤ n^{1/3}, since Q = (log n)^{o(1)} and log X ≍ log n.
  - For bounded Y the failure bound is below 1, while PNT mod 4 gives at least one P once Y ≥ Y₀(ρ).
  - The class ρ₀ − 1 is odd since 4 | ρ₀. The note's "H ≫ X^{1/2}" is not a hypothesis of Thm 1.3, but it is harmless.
  - No union over d is needed: each d uses its own Y with uniform constants. Correct.
- **Exact hitting (l.90–94).**
  - d₀ = n/(2P)·(1+O(1/P)), with relative error about 1/(2P). This is ≤ ρ/10 once P ≥ 5·10⁵, which forces c ≲ 10⁻⁶ (absolute).
  - Then d − d₀ ∈ [0.90ρd, 2.10ρd] ⊂ [ρd/2, 3ρd] (script).
  - Dh ≥ 0.99·DN ≥ 0.99·d/(2(1+ρ)²)·(1−o(1)) ≥ 0.45d.
  - 8J|I| ≥ Dh/1200 ≥ 3.75·10⁻⁴d > 3·10⁻⁵d = 3ρd.
  - ρd/2 ≥ ρn^{2/3}g²/2 > 126 for large n.
  - So e = d − d₀ is an integer in [126, 8J|I|], and Section 3 hits d exactly.
- **Constants.** Every threshold depends only on the fixed numbers 0.99, 1.625, 1.01, 1/256, ρ, and on the absolute constants of PNT mod 4 and of Thm 1.3. So c is absolute and n₀ depends on ε. g² ≤ (log n)^ε for n ≥ n₀(ε), because g = (log n)^{o(1)} (TT Sec. 8).

## Item 6. Coverage: PASS

Every n with 128 | n has D ≥ 32 and falls in exactly one regime. D ≥ 8W uses spectrum.md with the Kolpakov matrix of order n/32. D < 8W uses Sections 1–4 with J = D/32 ≥ 1. W → ∞ (W ≥ log* n), which is needed in TT for k = W² to absorb the O(W) shifts. That is an input from TT and holds for large n. Both regimes reach the same interval once c < 1/4 and c is below the regime-2 threshold.

## Where each hypothesis enters

| Hypothesis | Where it is used |
|---|---|
| 128 \| n | J = D/32 is an integer (Sec. 3). |
| m odd | Odd denominators (Sec. 2); λ_j/4 odd (parity); residue branch ν₂(m) = 0 < k/2. |
| D < 8W | Size estimates (l.86). |
| d ≥ n^{2/3}g² | P³ = o(M); tg³ = o(Δ); Koukoulopoulos range; e ≥ 126. |
| d ≤ cn | Y large, giving P ≥ 5·10⁵ for Sections 1, 2 and 4. |
| Pair certificate | End of Sec. 3, and spectrum.md for d ≥ 126. |
| Kolpakov eq. (2), Lemma 5, direct sums | Lists; Hadamard order s₁ (W \| g \| s₁); order n/32 when D ≥ 8W. |
| Paley | s₀ = p+1. |
| Koukoulopoulos Thm 1.3 (ε = 1/10, A = 4) and PNT mod 4 | Choice of the first prime with a working second prime. |

**Joint feasibility.** ρ = 10⁻⁵, c ≲ 10⁻⁶ and n ≥ n₀(ε) together satisfy every constraint. Yes, the parameter choices are jointly feasible.

## First gap / counterexample

None found. No counterexample was attempted beyond the arithmetic and coin checks, which passed.

## Documentation issues (not errors)

1. l.11 says "No full matrix of order n/32 is assumed". This is true, but in the regime D ≥ 8W such a matrix is constructed (Kolpakov). Say so explicitly.
2. l.41: L₀ = O(g+P+M/P²) mentions b_j but does not show that b_j = O(M/P³) is absorbed.
3. l.86 ("the proof of the width choices … still works") is terse for a P range much wider than TT's. Every step does hold (Item 5), but the note should state that s_j ∈ [N, N + w/(4t²)] and Δ/4 ≥ 4tK are rechecked uniformly.
4. Symbols are overloaded: d (target deficit vs Young's d, written d_res once), p (row index, column index and second prime), N (N_P vs the window start in l.88), X (tensor vs Koukoulopoulos's x), W (packet width vs W₃₂/W_J), c (constant vs c_i), Q, u.
5. l.88 lists "H ≫ X^{1/2}", which Thm 1.3 does not require. Q² ≤ H/X^{1/6} is the operative condition, with ε = 1/10.
6. Kolpakov is cited as v2, while v3 is current. The cited Lemma 5, eq. (2) and the direct-sum sentence keep the same numbers and content in v3.
7. Section 5 (prime quarters) is outside the claim and I did not examine it in depth. It does not support the theorem.

## What survives

The whole claim survives, conditional on inputs (i)–(iv) above.
