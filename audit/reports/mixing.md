# Examination of reflection.md, Section 6 (the remaining lengths)

Examiner: one cold agent, 15 December 2026. Materials: `audit/inputs/mixing/reflection.md` (Section 6 examined; Sections 1–5 taken as given), `mixed-primes.md` §§2–3, `prime-quarter.md` (notation). Pass 2 (`partial-basis.md`), `spectrum.md` and the two-thirds paper were not supplied.

## Overall verdict: PASS (conditional)

I found no error and no substantive gap. The argument works if four things are granted: (i) reflection.md Sections 1–5, including the two-interval lemma and the maximality of each reflected array (§4); (ii) mixed-primes.md §§2–3; (iii) pass 2 for 128 | n, which was not supplied; (iv) the auxiliary prime satisfies P = w^{1/3−o(1)}, which follows from reflection.md §1.

There are five documentation issues (D1–D5 below). The one with mathematical content is D1: the mixing constant κ has to be re-chosen for the new counting constants. Pass 4's literal κ is not shown to be enough. Re-choosing it is routine, and all parameter choices are then jointly feasible.

Scratch check (sanity only, not a proof): `<scratch>/mixing/check.py`. For b ∈ {2,4,8,16} and every integer four z with entries in [−b,b], it confirmed max|2Gz| = 4b (tight) and ‖Gz‖ = ‖z‖. It also confirmed the variance inequality "sum of squared deviations ≥ a/2" on 20000 random integer halves, and tabulated the lower-end threshold of item 1.

---

## Item 1. Range of the parts — PASS

Location: reflection.md §6, paragraph 1 (line 140), the sentence "For large n each is at least w^{2/3}(log w)^{ε/2} and at most …".

- **Lower end.** Each part is d_i ≥ d/b − 1 ≥ b^{−1/3} w^{2/3} (log bw)^ε − 1. This is at least w^{2/3}(log w)^{ε/2} once (log w)^{ε/2} ≳ b^{1/3}, i.e. log w ≳ b^{2/(3ε)}. The threshold is finite for each fixed ε, but it grows fast. For example ε = 0.2 and b = 16 need log w ≳ 10^4 (scratch table). That is allowed by "every sufficiently large n" with an ε-dependent threshold, which is how the Statement is phrased.
- **Upper end.** d_i ≤ ⌈d/b⌉ ≤ cw + 1. Choosing the final c strictly below both the odd-quarter constant of §5 (which includes the group limit l ≤ c₀′h, via 4Ph ∼ w) and κ gives d_i ≤ min(c_§5, κ)·w for large w.
- **Hypotheses of §5 at width w with ε/2.** First, d₀ = s₀ + s₁ = w^{2/3}(log w)^{o(1)} = o(w^{2/3}(log w)^{ε/2}), because P ≍ w^{1/3}/g² and g = (log w)^{o(1)}. Second, d_i − d₀ ≥ 8P, so l ≥ 1. Both hold.
- See D1: the κ here must be the re-chosen one, not pass 4's κ verbatim.

## Item 2. Pullback of a bounded kernel vector — PASS

Location: reflection.md §6, paragraph 2 (lines 142–146).

- **Half-integrality and the bound 2b.** Write G̃ for the block map that applies G = I₄ − J₄/2 on each reflected four and is the identity elsewhere. It is symmetric and an involution, so z ∈ ker H′ exactly when G̃z annihilates the retained (unspoiled, undropped) rows of H. On a reflected four, (Gz)_k = (z_k − Σ_{l≠k} z_l)/2. This is half-integral, and with |z| ≤ b it is at most (b + 3b)/2 = 2b. The bound is tight at (b,−b,−b,−b), which the scratch check confirms. Tail coordinates are unchanged.
- **Two-interval argument for 2x.** 2x is integral. On retained unspoiled rows, S(2x) equals minus twice the tail contribution, and the tails are constant on each half of a surviving group. By reflection.md §3, line 100, every spoiled row lies at outer indices in [0,a) ∪ [q,q+a) with a < ηq, together with the dropped groups. So S(2x) ∈ V outside the two intervals, which is exactly the hypothesis of §1 "Two intervals" (lines 47–60). The modulus is m = w/4, which is odd. 2P is a unit mod m because §1 imposes (P,m) = 1. Also S^TΠS(2x) = wΠ(2x) ≡ 0 mod m. Doubling only multiplies by a unit mod m.
- **Mixed-primes §2 with bound 4b.** That derivation (lines 42–51) uses four things: integrality of b′ = S(2x), so differences on a half are integer multiples of m; constancy mod m on every half; the identity ‖Πb′‖² = w‖Π(2x)‖², from S^TS = wI − I_h⊗(…) and the fact that Π commutes with S^T; and the fact that S^T preserves V. It uses no mod-four parity step; it says explicitly "We do not assume the mod-four congruence". With bound 4b:
  - the variance sum in units of m² is at most 16(4b)² = 256b², so e has at most 512b² nonzero entries, each at most √512·b < 23b;
  - S^T(b′ − me) ∈ V together with S^TS(2x) − w(2x) ∈ V gives 2x = (m/w)S^Te + v = ¼S^Te + v.

  Doubling changes the constants: 32D² becomes 512b², and 6D becomes about 23b. The parity logic is unchanged.
- The bound 4b is loose. Since G̃ is orthogonal, ‖2x‖² = 4‖z_core‖² ≤ 4wb², which gives a variance bound of 64b². Harmless.
- See D2 on the phrase "uses only the congruence and the variance estimate".

## Item 3. Counts of e and of bounded kernel vectors — PASS

Location: reflection.md §6, line 146; mixed-primes.md §2, line 53.

- **e.** There are at most 512b² positions among at most w core indices, with values in [−23b, 23b]. So the number of choices is at most (47b·w)^{512b²} = w^{O_b(1)}.
- **Bounded kernel vectors.** Given e, 2x is fixed on each half by one entry in [−4b, 4b]. There are 2h = O(w/P) halves. Then z_core = G̃x. The tails have length s₀ + s₁ = O(w/P) with entries in [−b, b]. The total is exp(O_b(w/P + log w)) = exp(o(w)), because P → ∞. Overcounting vectors that are not integral is harmless.

## Item 4. The touched block columns and the marked-set count — PASS (with D4)

Location: reflection.md §6, paragraph 3 (line 148); compared with §3 items 1–3 (lines 92–94), §3 line 100, and §5 line 136.

- **Which block columns.** Every event is placed at the same translated relative outer centers −ℓ, 0, 1, all with middle 0. §3, line 100 says: "No placement depends on the spatial coordinate". Event 1 uses (c,0,0). Event 2 uses (c,0,0) and (c,0,1). Event 3 uses (c−ℓ,0,j_F), (c,0,0), (c,0,1), (c+1,0,0) and (c+1,0,2), with j_F ∈ {0,1}. So every reflection lies in **at most five block columns**, which together hold at most 10 halves. Successive events use distinct spatial coordinates p′.
- **Consistency with §5.** §5 uses x + y + z = O(P/D + 1) events, i.e. x + 2y + 3z = O(P/D + 1) reflections. That number is unbounded as w grows, since D = O(g³) and D ≥ A > 32g². This does not contradict "a fixed number of block columns". The reflections are stacked along the P spatial coordinates of the same five block columns. This is possible because x + y + z = o(P) ≤ P, so distinct p′ are available. The claim is about block columns, not reflections, and it is correct.
- **Count.** Given e, recording one value of 2x on each of the ≤ 10 touched halves costs (8b+1)^{10}. This fixes x on those halves, and through G̃ fixes z_core and both marked sets there. Each reflected four lies inside one or two of these block columns. Every other half is unreflected, so z = x is integral with |z| ≤ b there, and the majority argument of mixed-primes §2 (line 59) applies verbatim with D = b:
  - nonzero rule: a strict majority of zeros fixes the shift;
  - |z| < b rule: two admissible shifts differ by 2b, and both halves are then constant with empty marked sets.

  At most u/P halves are exceptional; recording their locations and an initial value costs exp(O_b((u/P) log w)). Total: w^{O_b(1)} · O_b(1) · exp(O_b((u/P) log w)) ≤ exp(C_b(1 + u/P) log w).
- **Necessity.** The boundedness of the touched block columns is essential, not cosmetic. If the o(P) reflections were spread over unboundedly many block columns, the per-half recording would cost exp(o(P)), which the w^{−s/(5D)} bound at s ∼ 1/κ cannot absorb. The construction does satisfy boundedness.

## Item 5. The probability ranges of mixed-primes §3 — PASS (with D1)

Location: mixed-primes.md §3, lines 69–81.

The only inputs §3 takes from the arrays are:
- each A′_i is a maximal orthogonal sign array (reflection.md §4);
- the kernel-support bound |supp| ≥ w/d_i, which is general: the kernel projector has diagonal d_i/w;
- disjoint tails of total size T = O_b(w/min P_i) = w^{2/3+o(1)}; the reflections touch only core columns, so the tails are unchanged;
- count (3) for both marking rules (item 4);
- the exp(o(w)) tuple count (item 3);
- min P_i = w^{1/3−o(1)}.

With the modified constant C′_b:
- **1/κ ≤ s ≤ √w.** The base is at most (b√w + T)/(w − T) = w^{−1/3+o(1)} ≤ w^{−1/5}. The exponent in units of log w is C′_b + C′_b·s/P − s/(5b). Here s/P ≤ w^{1/6+o(1)}/w^{1/3−o(1)} → 0, but only relative to s. So the term C′_b·s/P is o(s), and choosing 1/κ > 10b(C′_b + 2) makes the exponent at most −2. Summing over s and the b types gives o(1).
- **√w < s ≤ δw, with δ = 1/(8b).** The base is at most (w/8 + T)/(w − T) < 1/2. The enumeration cost exp(C′_b(1 + s/P) log w) is exp(o(s)), because log w = o(√w) and log w/P → 0. Summable.
- **Many departures.** This case uses only the exp(o(w)) tuple count, independent signs, and coverage with T = o(w). None of it depends on the reflections.

## Item 6. Balanced splitting and a common constant — PASS

Write d = bq′ + ρ with 0 ≤ ρ < b: ρ parts of size q′ + 1 and b − ρ parts of size q′. These are integers, and §5 accepts every integer deficit at width w. The mixed deficit is Σ(w − r_i) = Σd_i = d. The constants κ′_b (re-chosen, see D1), c_§5 and c₀′ are absolute, and the list of b is finite. So c := ½·min_b min(c_§5, κ′_b) works for all b at once. The threshold on n depends on ε (item 1), which the Statement allows. No circularity: κ′_b depends only on b, and c only on κ′_b and the §1/§5 constants.

---

## Where each hypothesis enters
- **(P, w/4) = 1** (reflection.md §1, line 17): makes Π defined mod m in the two-interval step (item 2).
- **Spoiled rows confined to [0,a) ∪ [q,q+a), a < ηq** (§3, line 100): the two-interval hypothesis for kernel vectors (item 2).
- **Placement independent of p′** (§3, line 100) and **x + y + z = o(P)** (§5, line 136): five touched block columns (item 4).
- **P = w^{1/3−o(1)}** (§1): T = o(w), exp(o(w)) counts, and the w^{−1/5} base (items 3, 5).
- **Maximality of each reflected array** (§4): the s = 0 case of mixed-primes §3 (item 5).
- **Pass 2 for 128 | n** (§6, line 140): not supplied, so it was not examined.

## Findings, classified
- **Errors:** none.
- **Gaps:** none substantive.
- **Missing hypotheses:** none in Section 6 itself. It inherits the external dependencies listed above.
- **Documentation issues:**
  - **D1.** §6, line 140 says "the mixing limit κw of pass 4". In mixed-primes §3, line 77, κ is defined by 1/κ > 10D(C′_D + 2), with C′_D taken from pass 4's own count (3). The reflected count has a larger constant, for two reasons: e can have up to 512b² entries instead of 32D², and there is the recording factor. So κ must be re-chosen as 1/κ′ > 10b(C′_b + 2), with c shrunk below κ′. The Section's closing sentence "The constants may be made uniform" covers this in substance, but the text should say κ is recomputed. As written, using pass 4's κ verbatim is not justified.
  - **D2.** §6, line 146, "The proof there uses only the congruence and the variance estimate". The derivation also uses integrality of S(2x), the S^TS identity, and the fact that S^T preserves V. All of these hold here, so this is a wording issue only.
  - **D3.** The bound 4b on 2x is valid but loose: orthogonality of G̃ gives ‖2x‖² ≤ 4wb².
  - **D4.** "A fixed number of block columns" should name the number, five, and cite §3's "No placement depends on the spatial coordinate". It should also note that the number of reflections, O(P/D + 1), grows, and that only the block columns stay fixed.
  - **D5.** §6, line 150 ("A larger family at every width …") and the 128 | n case rest on documents that were not supplied. They were not examined.

## What survives
All of Section 6 survives as stated, under its inputs: Sections 1–5, pass 4 §§2–3, and pass 2 for 128 | n. For 8 | n with 128 ∤ n, every integer d in [n^{2/3}(log n)^ε, cn] is a maximal deficit once c is taken below the re-chosen κ′ and the §5 constant. This rests on Sections 1–5 and pass 4 §§2–3 alone.
