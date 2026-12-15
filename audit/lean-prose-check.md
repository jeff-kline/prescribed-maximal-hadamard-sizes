# Lean prose check (v1.1.0 candidate)

2026-12-15 · Claude Opus 5.5, fresh context, read-only except this file · commit `87ef490ee1d7f42bf214f6a3336eb02c26e613b9` with uncommitted candidate edits.

All reference numbers were checked against the source counters and `paper/main.pdf`. The gen_cert.py check was done by reading the script and comparing its template and its six lists with `CertData.lean` using `jq`; all match. Python was not run.

| Surface | Fragment | Verdict | Lean declaration and hypotheses | Fix |
|---|---|---|---|---|
| paper, abstract | "Lean 4 checks these two arrays and their combination with any Hadamard matrix into longer maximal matrices" | SUPPORTED | `C8_isMaximal`, `C19_isMaximal`, `kernelSum_no_sign` (x ∈ ker C8, y ∈ ker C19 over ℚ, s ±1 ⇒ s ≠ x+y), `deficits_32N` (W ±1, WWᵀ=N·I, 126≤d, d+180≤19N), `combine_isMaximal` | None. "Their" binds to the length-32 arrays. Propositions 12–13 combine the Proposition 10 arrays, and Lemma 16 uses W32⊗W_J⊗A, not a Hadamard matrix, so neither is covered. Over-read risk is low. |
| paper, after Prop 17 | "A third certificate … is checked in Lean; see the end of Section 7" | SUPPORTED | `uVec : Fin 32 → ℤ`; `dot_ker` with `C8_cert`, `C19_cert`; `u_sign_ne_zero` | — |
| paper, Formal verification | "formalization of finite steps of the argument" | MISDESCRIBED (minor) | `combine_*` and `deficits_32N` hold for all N and m, and the abstract steps for all L and k. These are not finite checks. | "formalization of parts of the argument" |
| " | Lemma 14 "in a general form … maximal partial Hadamard matrix of length mN"; "suffices that one vector …" | SUPPORTED (Lean more general) | `combine_sign` (W, C_i ±1), `combine_orth` (WWᵀ=NI, C_iC_iᵀ=mI), `combine_isMaximal` (WWᵀ=NI, 0<N, `KernelObstruction` over ℚ; no ±1 or orthogonality needed on C_i), `obstruction_of_separating` (u⊥ker C_i ∀i, u·s≠0 ∀ ±1 s) | — |
| " | "checks Proposition 17 through such a vector … half of their total" | SUPPORTED, note | `C8_cert`, `C19_cert` (aᵀC8 = bᵀC19 = 16u), `dot_ker`, `sum_natAbs` (16283014), `reach_bit` at 8141507 with `reach_sound`, `kernelSum_no_sign`. Kernels are over ℚ. That is equivalent for integer arrays, but the fidelity review's required item 2 asked the prose to say so. | See fix 3 |
| " | "A script transcribes …" | SUPPORTED | `CertData.lean` ← `gen_cert.py` (data verified identical) | — |
| " | deficit count, "for every Hadamard matrix of order N and every d with 126≤d≤19N−180", case 4J≥W; "126 to 428 at length 1024" | SUPPORTED | `frob_8_19`, `combine_rows`, `deficits_32N`; `deficits_1024` (126≤d≤428) via W32 (`W32_sign`, `W32_orth`, `W32_ker`) | — |
| " | G symmetric orthogonal involution; which quadruples stay ±1 | SUPPORTED | `G_transpose`, `G_mul_self`, `minus_even_iff`, `G_sign_even` (4∣Σc), `G_sign_odd` | — |
| " | reflecting disjoint fours, keeping ±1 rows; deficit grows by rows discarded | SUPPORTED | `reflect_keep` (A ±1, AAᵀ=\|n\|·I, ranges of the fours pairwise disjoint, any kept set whose reflected rows are ±1), `reflect_keep_card` (0<\|n\|; counting identity) | — |
| " | size of N_j, X and Y′, coset fact (Lemma 7) | SUPPORTED | `card_N` (r<2^k, j<2^k), `symmDiff_N01` (k≥1, r odd), `symmDiff_N02` (k≥2, r odd), `jstar_mem`, `cosets_meet_once` (x,y≠0, x≠y) | — |
| " | choice of x, y, z (Prop 10) | SUPPORTED | `hit_residue` (0<μ, μ and ω coprime, J odd, 3J+4μ(μ+ω)≤R). Its bound R+4μ(μ+3) is the paper's s ≤ T/μ+μ+3 with T ≤ R/4. | — |
| " | squared deviation (Lemma 5), bound a/2 (Lemma 11) | SUPPORTED | `dev_two_values` (values w, w+1; j(L−j)/L in unit scale), `dev_ge_half` (v a most frequent value) | — |
| " | admissible level; two admissible levels give one marked set, both senses | SUPPORTED | `admissible_of_few` (hypotheses \|c_i+ξ\|≤2b ∀i and 2·#marked<L, so near-definitional), `marked_unique_NZ`, `marked_unique_Lt`. The box bound is a hypothesis, which the closing sentence covers. | — |
| " | "Only these steps are formalized." | SUPPORTED, note | `frob_8_19'` (e ≥ 126 ⇒ 8a+19b=e, 8(a+b)≤e, the Section 6.2 step "by the argument of Lemma 14") is formalized but not named | Optional: "… Proposition 10 and of $a$ and $b'$ in Section 6.2;" |
| " | "Everything else is proved on paper only: …" | SUPPORTED | Complete via "the remaining steps". Corollary 2 is not named. | Optional: "… and Theorems 1 and 3 and Corollary 2." |
| README | status line | SUPPORTED | — | — |
| README | table: arrays row, "also machine-checked in Lean, through a single-vector certificate" | SUPPORTED | as Prop 17 above | — |
| README | table: "Lemma 14 at length 32N …; the single steps listed below" | SUPPORTED | For an arbitrary C8/C19/W32 assignment, Lemma 14 is one application of `obstruction_of_separating` to checked lemmas; it is not stated as a single theorem | — |
| README | "A Lean 4 formalization in …" | SUPPORTED | as above | Commit link targets (fix 1) |
| README / draft | "What is new" Lean bullet | SUPPORTED | `deficits_32N`, `combine_*`, `kernelSum_no_sign` | The bullet is already README line 20, identical to the draft |
| VERIFICATION | 47 declarations; standard axioms; no `sorry`/`native_decide`; `decide +kernel` | SUPPORTED | 47 `#print axioms` lines, no duplicates, all resolve to theorems; grep finds no `sorry`/`admit`/`native_decide`/`axiom`. The axiom claim rests on the CI strict check (not rebuilt here). | — |
| VERIFICATION | "the release record names the run for the candidate" | MISDESCRIBED (now) | ADMISSION R1 is PENDING and names no run | Fix 2 |
| VERIFICATION | gen_cert.py "reproduces the file exactly" | SUPPORTED | By reading and `jq` comparison; needs a UTF-8 locale | — |
| VERIFICATION | links | MISDESCRIBED until committed | `code/data/prop17-single-vector.json` and `audit/lean/fidelity-review.md` are untracked; the workflow and seed links resolve | Fix 1 |
| CORRECTIONS | 1.1.0 entry | SUPPORTED | `git diff` against HEAD and tag v1.0.0: only the date line and the three Lean texts changed | — |
| ADMISSION | Version 1.1.0 (candidate) | SUPPORTED, notes | "Required items applied": items 1, 3 and 4 are applied (`deficits_1024`; no `set_option`), but the "over ℚ" part of item 2 is missing. "Tier A" is undefined. Author approvals cannot be verified here. | Fix 3; optional: "(Tier A with a general Lemma 14, …)" → "(Lemma 14 in a general form, Proposition 17 and single steps, …)" |

No Lean identifiers leak into the paper, abstract or README prose.

## Required fixes

1. Commit `code/data/prop17-single-vector.json`, `audit/lean/fidelity-review.md` and this file, and add them to `MANIFEST.sha256`. The paper, README and VERIFICATION cite them, and gen_cert.py reads the JSON.
2. Before tagging, put the GitHub Actions run (ID and commit) of the final candidate in ADMISSION's R1 row. Until then, write "the release record will name the run for the candidate" in VERIFICATION.
3. Fidelity item 2 ("over ℚ"): record in the fidelity-review disposition that the prose omits "over ℚ" because, for integer arrays, the rational and real kernel-sum statements are equivalent. Alternatively add "over $\mathbb{Q}$" after "$\ker C_8+\ker C_{19}$" in the Formal verification paragraph.
4. Paper: replace "a Lean~4 formalization of finite steps of the argument" with "a Lean~4 formalization of parts of the argument".

Optional: the Section 6.2 step, Corollary 2, "Tier A". Aside: `lean/rounds/BRIEF.md` line 10 has broken nested backticks.


## Dispositions (root agent, 15 December 2026)

1. Applied: the certificate data, the statement review and this report are committed and in the manifest.
2. Applied: VERIFICATION.md now says the release record will name the CI run on the release commit; the run is added to ADMISSION.md before the tag.
3. Recorded, no prose change: for integer matrices the rational and real kernels span the same space, so the statement about ±1 vectors does not depend on the field; the note is in the statement review's header.
4. Applied with the author's approval: "of finite steps of the argument" became "of parts of the argument".
Optional items: the Section 6.2 count is covered by "With the deficit count of Lemma 14, also checked"; Corollary 2 is covered by "Everything else is proved on paper only"; "Tier A" was replaced in ADMISSION.md by a plain description.

Verdict: PASS WITH FIXES
