# Lean statement-fidelity review (round 1)

Process-separated AI review (Claude Opus 5.5, fresh context, read-only) of the Lean statements on branch `lean` at e731ba1, 15 December 2026. Verbatim report below. Dispositions: item 1 (`deficits_1024`) and item 4 (remove the profiler option) were applied in round 2 (commits 49a20de–d470c3a); items 2 and 3 concern the reader-facing wording and were applied there (see [the prose check](../lean-prose-check.md)), except that the reader-facing text does not say "over ℚ": for integer matrices the rational and real kernels span the same space, so the statement about $\pm1$ vectors is the same; the optional S2 composite was added in round 3 (`reflect_keep`, `reflect_keep_card`, commits 0fc07b3, 80b14ee). The optional two-class deviation lower bound and the bound on β were not formalized.

---

## Statement-fidelity audit of the Paper II Lean statements (R1)

I read every `.lean` file and the paper sections you named. I edited no files.

**Data check.** I recomputed the certificate data with `~/.venvs/claude/bin/python -I` (script in the auditor's private scratch directory):
- `mask8` and `mask19` equal the JSON arrays (sha256 2e19e1d4… matches).
- Both Grams equal 32I.
- `coefA·C8 = coefB·C19 = 16·uVec`.
- `weights = |uVec|`; their sum is 16283014, which is even, so half is 8141507.
- The bitset bit at 8141507 is 0. A separate meet-in-the-middle search finds no ±1 vector orthogonal to u.

### Table

| Lean name | Paper location (quote) | Verdict | Reason |
|---|---|---|---|
| `IsSignVec`, `IsSignMat` | ±1 rows | EQUAL | |
| `IsMaximal` | "no ±1 row orthogonal to every row" | EQUAL | Orthogonality is stated separately in the theorems. With zero rows it is false, which is correct. |
| `G` | §3 "G = I₄ − J₄/2" | EQUAL | |
| `G_transpose`, `G_mul_self` | "symmetric, orthogonal and an involution" | EQUAL | |
| `minus_even_iff` | "even number of minus signs then Σc ∈ {0,±4}" | EQUAL | |
| `G_sign_even` / `G_sign_odd` | "Gc is again ±1" / "three zeros and one entry ±2" | EQUAL | |
| `reflectMat` | "reflections … act on disjoint sets of columns" | EQUAL | G commutes with any permutation of the four columns, so the order inside the `Fin 4 ↪ n` embedding is irrelevant. With no fours it is 1. |
| `reflectMat_transpose` | symmetric | EQUAL | True even without disjointness. |
| `reflectMat_mul_self` | involution | EQUAL | The disjointness hypothesis is necessary and is present. |
| `gram_reflect` | §4 "orthogonal … by an orthogonal map" | WEAKER | Gram step only (see note A). |
| `orth_reflect_iff` | Prop 10 "c = Ĝc′ … orthogonal to every retained row" | EQUAL | Trivially true: it is the adjoint identity. |
| `cosets_meet_once` | Lemma 7 "cosets of distinct subgroups … meet in one point" | STRONGER | Any two distinct nonzero x, y. Proved. |
| `N` | §3 "N_j = {i ≠ j : bit ⌊log₂(i⊕j)⌋ of r set}" | EQUAL | `i ≠ j` excludes `log2 0`; indices are in `range g`. |
| `card_N` | "\|N_j\| = r" | EQUAL | `r < 2^k` is needed and present. |
| `symmDiff_N01` / `symmDiff_N02` | "X = {0,1}"; "Y′ = {1,3} … {0,2}" | EQUAL | Checked by hand for i < 4. Indices ≥ 4 cancel. |
| `jstar_mem` | "j_* ∈ N_{j_F} because r is odd" | EQUAL | The claim X ∩ Y′ = {j_*} is not pinned, but it follows by computation. |
| `frob_8_19` | Lemma 14 "126 ≤ d ≤ 19N−180 … a+b ≤ N" | EQUAL | No ℕ subtraction. The hypotheses are unsatisfiable for N ≤ 16. |
| `frob_8_19'` | §6.2 "a+b′ ≤ e/8" | EQUAL | The second conjunct follows trivially from the first. |
| `hit_residue` | Prop 10 "4μx+4(μ+ω)y+J_*z = R … s ≤ T/μ+μ+3" | EQUAL | The hypothesis abstracts "μ(μ+ω) = o(P)", and the bound has the paper's form. |
| `markedNZ`, `markedLt` | Lemma 11 "z nonzero (resp. \|z\| < b)" | EQUAL | Uses y = c+ξ = 2z, so the thresholds are 0 and 2b. |
| `Admissible` | "c+ξ in [−2b,2b] … strict majority unmarked" | EQUAL | With L = 0 it is false. |
| `admissible_of_few` | "fewer than P marked … true level admissible" | EQUAL | Trivially true (counting). Here L = 2P. |
| `marked_unique_NZ` / `marked_unique_Lt` | "every admissible level gives the same marked set" | STRONGER | ξ ranges over all of ℚ. With b = 0 the `Lt` version is trivial. |
| `dev_ge_half` | Lemma 11 "squared deviation … at least a/2" | EQUAL | |
| `dev_two_values` | Lemma 5 "j(L₀−j)n²/L₀" | EQUAL | `(j:ℚ)*(L-j)/L` elaborates with ℚ subtraction, and j ≤ L in any case. Covers the exact two-value case only (note B). |
| `mask8` … `weights` | Prop 17 data, "bit j set when column j is −1" | EQUAL | Verified above. u, a and b are not in the paper (note C). |
| `C8`, `C19` | §6.3 | EQUAL | Bit convention matches. |
| `C8_orth`, `C19_orth` | "mutually orthogonal within each array" | EQUAL | Proved. |
| `C8_sign`, `C19_sign` | | EQUAL | Trivially true by construction. |
| `C8_cert`, `C19_cert` | (Lean-only certificate) | DIFFERENT route | Proved. Not in the paper. |
| `reach`, `reach_bit` | (Lean-only) | — | Correct subset-sum bitset; proved, kernel time about 3 s. The link to `\|uVec\|` exists only inside the proof of `u_sign_ne_zero`. |
| `u_sign_ne_zero` | (Lean-only) | — | True. |
| `kernelSum_no_sign` | Prop 17 "ker C₈ + ker C₁₉ contains no ±1 vector" | EQUAL over ℚ | See check 3. |
| `C8_isMaximal`, `C19_isMaximal` | "each of C₈ and C₁₉ is maximal" | EQUAL | |
| `combine` | Lemma 14 "rows c ⊗ w_i" | EQUAL | |
| `KernelObstruction` | "kernels sum to a space with no ±1 vector" | EQUAL | With N = 0 it is true; with m = 0 it is false. Both are harmless. |
| `obstruction_of_separating` | certificate logic | EQUAL | |
| `combine_sign`, `combine_orth`, `combine_rows` | "product formula", additive deficit | EQUAL | |
| `combine_isMaximal` | Lemma 14 proof | STRONGER | General m and C_i, and no ±1 or orthogonality hypothesis on C_i. `hN` is needed (with N = 0 the array is empty and not maximal) and is present. True: W Wᵀ = NI gives Wᵀ W = NI. |
| `popcnt`, `W32` | "Walsh matrix W₃₂" | EQUAL | |
| `W32_sign`, `W32_orth` | | EQUAL | Proved. |
| `W32_ker` | "kernel of W₃₂ is zero" | EQUAL | |
| `deficits_32N` | Lemma 14 "In particular every d with 126 ≤ d ≤ 19N−180" | WEAKER | Existential only: it drops the Kronecker form and the "sum of deficits" clause. Those are covered by the `combine_*` lemmas. |
| `deficits_1024_instance(_428)` | non-vacuity | EQUAL | Covers the endpoints d = 126 and d = 428 only. |

### 1. Definitions and edge cases

All match the paper's notions:
- **Bit conventions.** The mask convention matches the paper and the JSON description. N_j uses the highest differing bit.
- **Edge cases.** These are handled: N = 0, L = 0, b = 0, empty `ι` and m = 0.
- **ℕ subtraction.** None appears inside a ℚ expression.

### 2. Degenerate truth

- **Trivially true:** `orth_reflect_iff`, `admissible_of_few`, `C8_sign`, `C19_sign`, `combine_rows`, and the second conjunct of `frob_8_19'`. All are harmless.
- **No unsatisfiable hypotheses.** `hit_residue` holds, for example, with μ = 1, ω = 0, J = 1, R = 7. For `deficits_32N`, the proved `W32_sign` and `W32_orth` satisfy the hypotheses at N = 32, and 126 ≤ d ≤ 428 is non-empty.
- **Instances are independent statements.** The two instances are standalone existentials. They demonstrate non-vacuity only if their proofs go through `deficits_32N`.

### 3. Proof coverage

**`deficits_32N` against Lemma 14.** It captures Lemma 14 at length 32N: ±1 entries, Gram (32N)I, maximal, and rows = 32N − d, for every 126 ≤ d ≤ 19N−180, given a Hadamard matrix of order N. The chain `frob_8_19` + `combine_*` + `kernelSum_no_sign`/`W32_ker` suffices. The proof would also need a reindexing to `Fin r`.

**`kernelSum_no_sign` against Proposition 17.** It is Prop 17 over ℚ. Rational vectors are the right notion for Lemma 14: X w_iᵀ is integral and each column of X equals Σ_i (W_iβ/N)·X w_iᵀ. The same holds for Lemma 16, where C^(i) is rational. The real-distance claim β > 0 in eq. (gap) (Lemma 5) is not stated in Lean. It follows from `C8_cert` and `u_sign_ne_zero`: u·s is a nonzero integer, so β ≥ 1/‖u‖².

### 4. What could mislead a reader

- **A.** S2 is never pinned as one theorem. That would be: reflect, discard the spoiled rows, and an orthogonal ±1 array with deficit + #discarded remains.
- **B.** Two steps are not covered: the two-class lower bound a′(L₀−a′)(n/2)²/L₀ in Prop 10, and Lemma 5's "a range of two units costs at least 2n²".
- **C.** Lean proves Prop 17 with a third certificate (u, a, b). The paper describes two other computations, the mod-p check and the exact basis. The u/a/b data lives only in `lean/rounds/witness.json`.
- **D.** S1–S8 are disconnected abstract steps. No theorem links them to Kline's array. "Lean checks Lemma 7 / Prop 10 / Lemma 11" would overstate. The honest claim is "single steps of".
- **E.** Lean covers only case 4J ≥ W of §6.2, and only given the Hadamard matrix of order n/32. Lemmas 15–16 and Theorem 1 are not covered.

### After reading the R1 report and the plan

- **Plan wording on the instances.** Plan §2/§7 says deficits "126 to 428" at length 1024 are "checked in Lean". The pinned instances cover only the two endpoints.
- **Bound in `hit_residue`.** The R1 mirror is correct that the true bound is R + 12μ. Lean's R + 4μ(μ+3) is the paper's weaker form, which is acceptable.
- **R1 deviations.** All of them preserve content or remove a needless hypothesis (`orth_reflect_iff`).
- **Debug option.** `set_option profiler true in` on `reach_bit` should be removed before release.
- **Possible decidability issue.** The open `Decidable` issue is a proof-route concern for `C8_sign`/`C19_sign`, not a fidelity concern.

Verdict: PASS WITH NOTES

Required changes:
1. Add `deficits_1024 : ∀ d, 126 ≤ d → d ≤ 428 → ∃ …`, or prove the two instances, by applying `deficits_32N 32 W32 W32_sign W32_orth` directly. This makes non-vacuity syntactic and matches the plan's "126 to 428" wording.
2. In the R4 prose, say Prop 17 is checked via the single-vector certificate (u, a, b) over ℚ. Publish `witness.json` under `code/data/` and cite it there. Do not imply that the paper's mod-p or exact-basis computations were formalized.
3. In the R4 prose, describe Lemma 7, Prop 10 and Lemma 11 as "abstract single steps of", not as the lemmas themselves. State that the 128 | n coverage is case 4J ≥ W only, given a Hadamard matrix of order N.
4. Remove `set_option profiler true` from `Cert.lean` before tagging.

Optional: pin the S2 composite and the two-class deviation lower bound (note B). Optionally also pin β ≥ 1/‖u‖² as a real-distance corollary.
