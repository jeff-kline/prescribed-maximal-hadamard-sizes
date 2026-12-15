# Audit ledger (append-only)

## 2026-12-15 — prose approval and audit dispatch

- Author approved the abstract and README introduction verbatim ("yes; yes"). Record: `audit/approved-prose-2026-12-15.md`, SHA-256 86e8452c….
- Inputs for every lane were copied into `audit/inputs/<lane>/` and hashed in `audit/INPUTS-2026-12-15.sha256`. Each examiner received only its folder, neutral questions and the report path. None received the handoff, the release plan, chat history, grades or other reports.
- Routing (coordinator: Claude Opus 5.5, `claude-opus-5-5`, fresh session for Paper II):

| Lane | Report | Model | Effort | Context |
|---|---|---|---|---|
| Odd-quarter base | `audit/reports/core.md` | Claude Opus 5.5 | high | fresh subagent |
| Reflection step | `audit/reports/reflection.md` | Claude Opus 5.5 | high | fresh subagent |
| Mixing at $n=bw$ | `audit/reports/mixing.md` | Claude Opus 5.5 | high | fresh subagent |
| $128\mid n$ | `audit/reports/high-divisibility.md` | Claude Opus 5.5 | high | fresh subagent |
| Barrier (Theorem 3) | `audit/reports/barrier.md` | Claude Opus 5.5 | high | fresh subagent |
| Certificates and finite tests | `audit/reports/certificates.md` | Claude Opus 5.5 | high | fresh subagent |
| Priority | `audit/reports/priority.md` | Claude Sonnet 5.5 | medium | fresh subagent |

These are process-separated AI reviews from the same model family as the coordinator, not independent expert review.

## Open author items at dispatch

- Full texts of Beder (1998) and Bulutoglu–Kaziska (2009): requested, no answer yet.
- Reach (MISSING): proceed on standalone merits or hold; no answer yet.
- Scope (keep Theorem 3 in this paper) and Paper I cross-reference: coordinator's recommendation stands until the author says otherwise.

## 2026-12-15 — packaging decisions while audits run

- Publication order: the source `certificates.json` holds seven width-32 pairs and a special record that belong to Paper I. Only the (8,19) pair is needed here. It was extracted unchanged into `code/data/seed-pair-8-19.json` (A: 24 rows, B: 13 rows, two relations of length 37). Paper I's other certificates are not copied, so this repository does not publish them first. `make verify-node` will therefore not run the original `check.mjs`, which reads the full file.
- `code/seed_pair_check.py` (standard library) reimplements the (8,19) part of `check.mjs`: orthogonality, rank 32 modulo 1000003, both relations, the meet-in-the-middle obstruction with controls, and the 8/19 coin range. It runs in 0.3 s with the project `.venv` (Python 3.9.6). Corrupted inputs (one row bit flipped, one relation coefficient changed, the two relations made equal) each fail with an assertion.
- Environments: project `.venv` (Python 3.9.6, `sys.prefix != sys.base_prefix` True); skill tooling `~/.venvs/release-tooling` (Python 3.12.16, True).

## 2026-12-15 — report received: mixing

- `audit/reports/mixing.md` (SHA-256 in `audit/reports/SHA256SUMS` once all reports are in). Verdict **PASS (conditional)** on reflection.md §6, given §§1–5, mixed-primes §§2–3 and the 128 | n note. No error, no substantive gap.
- Dispositions (coordinator):
  - D1 (κ must be re-chosen for the larger counting constants: e has up to 512b² entries of size < 23b, plus a recording factor for ≤ 10 touched halves): **accept; fix in paper** — state 1/κ′ > 10b(C′_b+2) and take c below κ′.
  - D2 (the §2 derivation also uses integrality of S(2x), the SᵀS identity and Sᵀ V ⊆ V): **accept; wording in paper.**
  - D3 (bound 4b loose; orthogonality gives ‖2x‖² ≤ 4wb²): documentation; optional.
  - D4 (name the number of touched block columns, five, and note that reflections stack along spatial coordinates): **accept; state in paper.**
  - D5 (not examined here: 128 | n): covered by the high-divisibility lane.
  - Item 1 note: the lower-end threshold grows like log w ≳ b^{2/(3ε)}; allowed by "sufficiently large" with an ε-dependent threshold. Paper should say the threshold depends on ε.

## 2026-12-15 — report received: high-divisibility

- `audit/reports/high-divisibility.md`. Verdict **PASS (conditional)** on partial-basis.md for 128 | n, given the seed certificate, the two-thirds paper §§3–5, 8, Young v1 §§2–3, Kolpakov (eq. (2), Lemma 5, direct sums; same numbering in v2 and v3, read as PDFs) and Koukoulopoulos Thm 1.3 (hypotheses checked: ε = 1/10, A = 4, Q² ≤ H/X^{1/6}). No error, gap or missing hypothesis. Constant c ≲ 10⁻⁶ (forces P ≥ 5·10⁵); threshold depends on ε.
- Dispositions:
  - Doc 1 (when D ≥ 8W a Hadamard matrix of order n/32 is constructed from Kolpakov, not assumed): **accept; paper and README say "constructed from Kolpakov's theorem when D ≥ 8W; not needed otherwise".** The approved abstract does not mention order n/32, so no prose reapproval.
  - Doc 2 (b_j = O(M/P³) absorbed in L₀): accept; paper.
  - Doc 3 (state the uniform recheck of the width choices over the wider range of P): accept; paper.
  - Doc 4 (overloaded symbols): accept; single notation in paper.
  - Doc 5 ("H ≫ X^{1/2}" is not a hypothesis of Thm 1.3): accept; paper cites the operative condition.
  - Doc 6 (Kolpakov v3 current, same numbering): accept; cite v3 with a note that numbering agrees with v2 as cited by the two-thirds paper.
  - Doc 7 (§5 of partial-basis.md outside the claim): not used.

## 2026-12-15 — report received: barrier

- `audit/reports/barrier.md`. Verdict **PASS** on redirect.md §§2–3 (Theorem 3) and PASS at paper rigour on the feasibility example (§1). Independent explicit-matrix check of the full congruence (1) at P = 5, 13, 17, 29, 37, g = 256, 512: 0 violations; independent scalar re-enumeration reproduces 5120/64. The mixed case |λ| = t − 4 occurs (P = 5), so t − 4 cannot be raised to t in general.
- Dispositions:
  - (a)–(c) (|B| ≤ 32 needs (4+|Z|)(4−|Z|); Parseval used; y_F = 0 ⇒ z_F sign vector): accept; write out in paper.
  - (d) C congruence holds mod g, not only mod 128: accept; state the sharper form where it costs nothing.
  - (e) Direct case: the full congruence needs g | 8(P−1), sharper than g | 16(P−1): accept as a sharpening remark; the theorem is unaffected.
  - (f) First-prime interval inside [Y, 2Y] (e.g. [Y, 1.1Y]): accept; paper.
  - (g) "A new approach must change …" is broader than proved (other levers: m even, t ≠ 4P, other tails): **accept; paper states only what is proved.** The draft introduction already limits the claim; it will add that Theorem 3 does not contain the earlier bound.
  - Section 1 implicitly needs Young's L_ν to commute with D₂ (true for the types used): accept; state in paper.
  - Item 6 (neither statement contains the other; same leading term; the earlier bound also covers m even and has the stronger constant): **material for claim wording.** The paper introduction will say so. The approved abstract's phrase "extending Kline's bound for Young's own blocks" is to be raised with the author as a possible precision change (it can be read as containment). Not changed without approval.

## 2026-12-15 — report received: core (odd-quarter base)

- `audit/reports/core.md`. Verdict **PASS**, conditional on (C1) the finite (8,19) kernel-sum certificate and (C2) Kolpakov's packets and Hadamard orders via the two-thirds paper. Items 1–6 PASS (item 5 conditional on C1). Koukoulopoulos Thm 1.3 read; residue choices tested on 10500 random cases; two-interval step re-derived, with a toy showing both equations are needed. Uniform constants: c₀′ ≈ η/2, η ≈ 1/320. The final message did not reproduce the report in full; the file is the record.
- Dispositions:
  - C1: covered by the certificates lane and by `code/seed_pair_check.py`. C2: Kolpakov eq. (2), Lemma 5 and direct sums read in v2 and v3 by the high-divisibility lane. **Closed by cross-reference** once the certificates lane reports.
  - Overloaded letters (D, A, B₀/B₁): accept; single notation in paper.
  - "Outer-first order" = outer index most significant: accept; define in paper.
  - mixed-primes §1 "Equivalently, failure of uniform constants…" not a true equivalence: accept; omit in paper.
  - Overestimated support counts: documentation; no change needed.
  - Koukoulopoulos condition stated more strongly than needed: accept; cite the operative condition.

## 2026-12-15 — report received: priority

- `audit/reports/priority.md`, raw log `audit/search/priority/querylog.tsv`. Verdict **PARTIAL**: no overlapping statement of A or B found in the searched corpus; Beder (1998, and its 2000 erratum) and Bulutoglu–Kaziska (2009) not readable (403, no abstracts in OpenAlex/Semantic Scholar/Crossref). Young: v1 only (v2 404), 0 citing works. Kolpakov v2→v3: only a version stamp and a "Formal verification" paragraph differ (text diff). Citing works: Beder 15, Bulutoglu–Kaziska 8, screened, none relevant.
- **Material credit finding.** The reflection $I_4-J_4/2$ is known as a switching operation on Hadamard matrices. Coordinator read Orrick, *Switching operations for Hadamard matrices*, arXiv math/0507515v4 (SIAM J. Discrete Math. 22 (2008) 31–50, doi:10.1137/050641727), §§2–3.2 (saved in `audit/search/coordinator/`): switching a closed quadruple negates the 4×(n/4) all-equal block, which is exactly the action of $I_4-J_4/2$ on four rows (or, transposed, four columns) on which every row has an even number of minus signs. Abiad, Egan and Mohnen, arXiv:2611.18296 (13 Nov 2026, abstract read), relate Orrick's switchings to Godsil–McKay and Wang–Qiu–Hu switching. Neither applies the map where some rows have an odd count, nor to partial matrices, nor discards rows to set a size.
- Dispositions:
  - Credit Orrick (and Abiad–Egan–Mohnen for the connection) in the paper introduction, earlier-work section and README *What is new* / *Earlier work*. Done in the non-approved parts.
  - The approved abstract and README introduction introduce the reflection without credit. Proposed change to the author (needs approval): name Orrick's switching in the abstract sentence that introduces the reflection.
  - Beder/Bulutoglu–Kaziska unread: P1 stays PARTIAL; author asked for full texts (no answer yet). The "Beder asked …" sentence rests on the PREV record (publisher preview of Beder §2) and on Bulutoglu–Kaziska's title; recorded as a residual.
  - Gaps 2–3 (Manjhi 2025, Goldberger–Strassler 2021, circulant partial Hadamard 2023, Vijayan 1976, Shrikhande–Bhagwandas 1970): residual; Craigen et al. 2013 and Verheiden 1978 were read in full for PREV.

## 2026-12-15 — report received: certificates

- `audit/reports/certificates.md`. Verdict **PARTIAL** overall, with items 1–3 and 5 PASS. The (8,19) pair (source `pairs[5]`) is reproduced with independent code and by an exact rational check without a modular step (rowA ∩ rowB has dimension 5; an integer meet-in-the-middle on its basis finds no ±1 vector in ker A + ker B). Lifting carried out on the data: the determinant of the selected rows is ≡ 793421 mod p, all denominators are prime to p, and the lifts reduce to the given lists. Both arrays are individually maximal. Controls have teeth: one list alone fails, and deleting a row lets the search find it.
- Item 4 PARTIAL (scope, not error): `check-reflection.mjs` takes the D₀ block list of reflection.md §2 as input rather than deriving it from Young's Z; independent re-implementation in 584 layouts, including ℓ in the true range at g = 8, 16, matches. `check-redirect.mjs` enumeration reproduced (5120/64), which proves the §2 claim for this block family, given g ≥ 256.
- Item 5 finding: in `check-redirect.mjs` the eight "Gram" identities, n = ht + s₀ + s₁ and Σx = Σy hold by construction (sympy residual 0); only nonnegativity and width bounds can fail. So "check the redirected Gram on all eight spaces" overstates it.
- Dispositions:
  - Core C1 closed: the certificate holds (two independent methods plus `code/seed_pair_check.py`).
  - Consider adding the modular-free exact kernel-sum check to `make verify` as a second method (standard library, rational elimination): **accept, coordinator to implement.**
  - The derivation of the D₀ block list from Young's Z is a proof step, not a checked fact: it is item 2 of the reflection lane; dispose there.
  - The paper and README describe the redirect script only as an enumeration of the necessary congruences plus arithmetic identities, not as a check of the Gram. **Accept.**
  - The remark in spectrum.md that p may divide h has no content (rank 32 suffices): accept; omit in paper.

## 2026-12-15 — report received: reflection

- `audit/reports/reflection.md`. Verdict **PASS, conditional on the base construction**. Items 1–7 PASS. Independent tests from Young's formulas with ℓ in the true range [8g, 32g), wrap and random flips (g = 8: all 16 cases; g = 16: r ∈ {3, 15}); a control reproduces the failure of a fixed j_F for r = 3, 7 (and r = 1, 5), confirming that the bit-1 rule is needed. Two-interval injectivity tested over 𝔽₃, 𝔽₅, 𝔽₇; a control shows one equation alone can fail.
- Conditions and dispositions:
  - B1 (H maximal for every 1 ≤ l ≤ c₀′h needs the uniform projection gap of mixed-primes §1, not supplied to this lane): **closed by cross-reference** to `audit/reports/core.md` item 6 (PASS, c₀′ ≈ η/2, η ≈ 1/320). The paper proves the uniform version in one place.
  - G1 (supply of successful primes at P ≍ n^{1/3}/g², outside the range written in prime-quarter.md): **closed by cross-reference** to `audit/reports/core.md` item 1 (PASS at that range: H/X^{1/2} ≍ g³, Q² ≪ H/X^{1/6}); this lane checked the same conditions. The paper writes the count at this range.
  - D1 (the two full reflections of event 2 share one spatial coordinate), D2 (x+y+z = O(P/D + D)), D3 (list the common offsets in the oddness proof), D4 ("unreflected surviving rows" = surviving rows of H before the map), D5 (constants 2c₀′ < η, c < c₀′), D6 (|Y| = 2): **accept; all in paper.**
  - θ ≠ 0 essential (θ = 0 would make gcd(D, A) = A): accept; say so in paper.

## 2026-12-15 — all seven reports in

| Lane | Verdict | Open after cross-reference |
|---|---|---|
| core | PASS (cond. C1, C2) | none (C1 by certificates, C2 by high-divisibility) |
| reflection | PASS (cond. B1, G1) | none (B1, G1 by core) |
| mixing | PASS (cond.) | κ re-chosen (paper) |
| high-divisibility | PASS (cond.) | none |
| barrier | PASS | wording of the relation to the earlier bound |
| certificates | PARTIAL (scope of finite checkers) | describe scripts accurately |
| priority | PARTIAL | Beder, Bulutoglu–Kaziska unread; credit Orrick |

No claim failed. Hashes in `audit/reports/SHA256SUMS`. Remaining work: integrate into a full paper, end-to-end proof check, claims audit, verification package.

## 2026-12-15 — prose amendment approved

- Author: "approved" (read as both changes). Recorded in `audit/approved-prose-2026-12-15.md` (amendment section).

## 2026-12-15 — paper assembled; packaging

- `paper/main.tex` now has Sections 2–7 written from prime-quarter.md, reflection.md, mixed-primes.md §§1–3, partial-basis.md, spectrum.md and redirect.md §§1–3, with the accepted dispositions folded in: one notation (μ, ω for Young's D₀ multiplicity and 1+4ℓg; J_* for the odd cost; n = 32Jw for 128 | n); outer index most significant; uniform constants with 2c₀′ < η, c₁ < c₀′/2; κ_b with 1/κ_b > 10b(C′_b+2); e has ≤ 512b² entries < 23b; five touched block columns; ε-dependent threshold; Kolpakov constructs the order-n/32 matrix when 4J ≥ W; operative Koukoulopoulos condition Q² ≤ H/X^{1/6}; first prime in [Y, 1.1Y] for the redirection remark; L_ν commuting with D₂; g | 8(P−1) remark; Parseval and the y_F = 0 ⇒ z_F sign step written out; no false "equivalently"; θ ≠ 0 explained; D1–D6 of the reflection report.
- Coordinator correction while writing: the draft said "every positive multiple of g up to n is a Hadamard order"; the predecessor (line 118) says every multiple of W; fixed, with k = W² from its Section 8.
- Introduction: notation aligned (4μ, 4(μ+ω), J_*); the earlier-work sentence now says neither barrier contains the other; "no Hadamard matrix of order n/32 is needed" replaced by "assumed … constructed from Kolpakov when the power of two is large".
- Verification: `make verify` = seed_pair_check.py, kernel_sum_exact.py (new, modular-free), barrier_enumeration.py (Python port of the enumeration in check-redirect.mjs; same counts 5120/64), local_checks.py (pivot table, Walsh mixing facts, residue/gcd choices, coin counts); transcript `code/checks/expected.txt`; MATCH. `make verify-node` runs the five original Node checks from `code/node/` (byte-identical copies) against `code/checks/expected-node.txt`; MATCH with Node v24.24.0. check.mjs is not included (it needs the full certificates.json of Paper I). All four Python scripts refuse to run under -O. Corrupted inputs: bit flip in a row, relation coefficient +1, equal relations → seed_pair_check exits 1; bit flip → kernel_sum_exact exits 1.
- `make paper`: three passes, SOURCE_DATE_EPOCH 2026-12-15 18:00 UTC; two builds byte-identical; 16 pages; 19 Type 1 fonts, no Type 3; text layer extracts the author name.
- Dispatched: end-to-end examination of the assembled paper (frozen inputs `audit/inputs/assembled/`, digests `audit/inputs/assembled.sha256`), report `audit/reports/assembled-paper.md`.

## 2026-12-15 — report received: assembled paper (end to end)

- `audit/reports/assembled-paper.md`. No FAIL. PASS: Cor 2, Thm 3, Lemmas 6, 7, 8, 11, 14, 15, 16, 18, Props 9, 12, 13, 17 (Prop 10 given Lemmas 4–5). PARTIAL: Thm 1, Lemma 4, Lemma 5 (through G1–G3), Remark 19 (sketch). Parameters jointly feasible; the four cases exhaust all large multiples of four with compatible constants. Kolpakov eq. (2)/Lemma 5 (v3) and Koukoulopoulos Thm 1.3 read and match. Independent simulations: J_* odd, costs exact, subset property; barrier enumeration at g = 256 (P = 5: 192 pairs, 128 with |λ| = t−4).
- Dispositions:
  - G1 (gap; table citation wrong): the eight cells in columns 2 and 3 need multiplicity ≫ q; prime-quarter.md had the fix (pre-allocate ⌊M/(10P)⌋ to each) and my draft omitted it. **Fixed**: §2 now states the margins from [kline, §4] (checked against its text: x_j ∈ (M/P−P, M/P], y_0,y_1 = O(P²), y_2,y_3 = 2M/(P+1)+O(P²)) and the pre-allocation; citation corrected from §3 to §4.
  - G2 (missing hypothesis s_1 ≥ N_P + Δ_P/8): prime-quarter.md had "choose s_1 in the upper half"; omitted in draft. **Fixed** in §2.
  - G3 (gap in the energy on dropped rows): **fixed** in Lemma 5 with 4‖(T_ja_j)_drop‖² ≤ λ_j·#touched.
  - Citation [kline, Section 8] for the order-n/32 matrix → **fixed** to Section 7.1.
  - Abstract/README introduction say Kline's maximal matrices "change size only in steps of 4P"; at fixed P his sizes are multiples of 4P that differ by multiples of 16PK. **Approved prose: proposed rewording sent to the author.**
  - Remark 19 is a sketch: **fixed** — labelled as a sketch not used elsewhere; intro softened to "appears to give … (we sketch this)". README What-is-new to match.
  - Possible sharpening (t instead of t−4 for P > 5 in the tested primes): observation only; not claimed. Open question recorded here.
  - Documentation: reflection definition now covers pair reflections; Lemma 6 parenthetical replaced; Lemma 7 sentence on the centre corrected; Lemma 14 j ≥ 0 justified; constants renamed c₀′, c₁, c₂ → τ, τ₁, τ₂ (clash with Young's masks c₀, c₁); second prime renamed p₀ (clash with spatial coordinate p). Remaining overloads (T, U, Y, R, E, L₀ vs L₀′, ℓ vs l) are local and defined where used: accepted as documentation, not changed.
- Note: G1 and G2 were fixes already present in the audited notes and lost in my transcription; the end-to-end check caught them. The repaired passages need a cold re-check (planned with the claims audit).

## 2026-12-15 — author approved the Kline-sizes wording

- Author reply "approved" to the single proposed wording. Applied identically in the abstract and the README introduction: "but the numbers of rows of its maximal matrices are multiples of $4P$ for a prime $P$ near $n^{1/3}$." Recorded as the second amendment in `audit/approved-prose-2026-12-15.md`.
- Root check of the repaired citations against PREV's numbering: §3 primes, §4 widths and table (line 147: every $s_1\in[N_P,N_P+\Delta_P/4]$ congruent modulo $4tK$), §6 repair, §7.1 order-$n/32$ matrix. Consistent with the paper.
- Rebuilt: 17 pages, no warnings; PDF SHA-256 a6a3317b…; `make verify` MATCH.
- Dispatched two cold checks: Section 2 re-examination (frontier tier; report `audit/reports/section2-recheck.md`) and the claims-consistency audit (Sonnet tier; `audit/claims.md`). Tree frozen while they run.

## 2026-12-15 — claims audit received

- `audit/claims.md`: PARTIAL, to become PASS once F-4, F-5 and F-6 are closed at the freeze. The abstract and README introduction match the approved text byte for byte.
- Dispositions:
  - F-5 (README draft status vs ADMISSION candidate): to be closed at the freeze, when the README status becomes the candidate wording.
  - F-4 (A1 row stale): to be closed at the freeze, after the Section 2 re-check.
  - F-6 (PDF hash, MANIFEST, CFF): to be filled at the freeze. The CFF repository URL stays: it is the planned public location.
  - F-1 (Theorem 3 bullet missing hypotheses): fixed in the README.
  - F-2 (Corollary 2 bullet missing quantifiers): fixed in the README.
  - F-3 ("two separation conditions"): replaced by the actual placement rule of Section 3.
  - F-7 (docstrings): `local_checks.py` now says Section 2; the `seed_pair_check.py` list now includes step 5. `make verify` still MATCH.
  - F-8: a README sentence now points to the Node scope limits.
  - F-9: "proof lanes" replaced by "proof examinations". "Working notes" names the sources and is kept.
  - F-10: Crossref gives pages 3381–3383 for doi:10.1016/j.jspi.2009.02.003, matching the paper. The figure 3381–3386 in `audit/reports/priority.md` is a slip in a hashed report, recorded here and not edited.
  - F-11: PREV `paper/main.tex` line 54 is `\begin{corollary}\label{count}`, numbered Corollary 2 after Theorem 1. The ADMISSION citation is correct.

## 2026-12-15 — Section 2 re-check received

- `audit/reports/section2-recheck.md`: overall PASS. The pivot table, Lemma 4, the $B_1$ deficit range (brute force over $s_1/32=16..399$, both endpoints sharp), eq (gap), and the one-exception and no-exception steps all PASS. G1–G3 are confirmed closed.
- Dispositions:
  - D2 (error, minor; conclusion true): "$s_1-h+l\le\Delta_P/4+\tau h$" can fail by $O(\Delta_P/t)$. **Fixed** with a self-contained bound: $t(N_P-h)=s_0+s_1-2N_P\le3\Delta_P/8+1$, giving $\le\Delta_P/2+\tau h$. The examiner's alternative cited bounds ($s_j\le35N_P/32$, $h\ge61N_P/64$) were not found by grep in PREV and so were not used.
  - D3 (gap, minor): the Paley types with $j\in\{0,1\}$ also touch direction $j$ but occupy fewer than $4P^2=o(q)$ offsets; the boundedly many list intervals are now stated. **Fixed**.
  - D1 (documentation): now cites both [young, §2] and [kline, §4]. **Fixed**.
  - D4 (documentation): $\lambda_j\ge13N_P/8$ is now derived inline. **Fixed**.
  - D5 (documentation): replaced the garbled $S^\top S=SS^\top$ sentence with the argument that $S$ commutes with $G$. **Fixed**.
  - D6 (overloaded symbols $B_0,B_1$; $L_0$ vs $L_0'$; $Q$ vs $Q_j$): accepted as documentation; each is defined where used.
- These edits are text added after the re-check, so they go to a short cold check of the five passages (`audit/reports/section2-edits-check.md`).

## 2026-12-15 — edits check received; freeze

- `audit/reports/section2-edits-check.md`: all five edited passages PASS, with no error, gap or missing hypothesis. Documentation: $G$ was used both for the Gram matrix and for $I_4-J_4/2$; the Gram matrix is now $\Gamma$. Sharpening noted, not applied: the $O(1/P_*)$ term is unnecessary for $T_0,T_1$, and the stated bound remains true.
- Freeze: the README status is now the candidate wording, ADMISSION A1 is PASS, and the PDF hash (c637f925…) is recorded in VERIFICATION.md. Reports were rehashed (10 entries in `audit/reports/SHA256SUMS`).

## 2026-12-15 — candidate audit link fixes

- `release_audit.py --state candidate` failed only on local Markdown links. The 16 frozen Markdown inputs under `audit/inputs/` are byte copies of the working notes, and their relative links point into the source workspace. They were renamed to `*.md.txt` so that they are not read as repository documents, and the path column of `audit/INPUTS-2026-12-15.sha256` was updated to match. Their bytes are unchanged: `shasum -c` gives all 32 entries OK.
- `audit/claims.md` quoted two links from VERIFICATION.md. The opening parentheses of these quotations are now backslash-escaped, so they display unchanged but are no longer parsed as links. No finding text changed.

## 2026-12-15 — author decisions; private repository

- The author accepts P1 as PARTIAL: the Beder (1998) and Bulutoglu–Kaziska (2009) full texts were not openly accessible.
- Reach is MISSING. The author: "okay - there is our own pending private repo (paper i)". Decision: proceed on standalone merits. Paper I is still unpublished and has no DOI, so it is not cited.
- The author authorized creating a private GitHub repository and pushing to it. Repository: jeff-kline/prescribed-maximal-hadamard-sizes, private. No public visibility, tag, release, Zenodo action or site change is authorized.

## 2026-12-15 — pre-publication P1 rescan

- Authorized by the author ("1 approved. not 2, not 3"): rescan yes; public visibility and tag/release no.
- `audit/P1-RESCAN-2026-12-15.md`: no earlier or concurrent statement was found, and nothing new on maximal partial Hadamard matrices. AIRR was added as a source. Third-party pages are gitignored, with their digests appended to `audit/THIRD-PARTY-LOCAL.sha256`.
- The rescan must be repeated if the tag comes more than 7 days later; the tag waits for Paper I.

## 2026-12-15 — outside feedback on the private repository; first fixes

The author forwarded a reviewer's comments: provisional grade 4+; three fixes requested before publication. They report that all 235 manifest entries verified and that both transcripts reproduced. They did not audit every proof.

1. README overstated the random mixing result. **Fixed**: the What-is-new bullet now states the hypotheses of Propositions 12–13: the matrices of Sections 2–5 at length $w\equiv4\pmod 8$, deficit at most $\kappa_bw$, tails sent to disjoint positions, existence of a good choice for large $w$, and no claim for arbitrary maximal matrices. This bullet is not approved prose.
2. Abstract: Kline's $4P$ restriction should say $n\equiv4\pmod 8$ (at other lengths his prime is near $(n/2^a)^{1/3}$, not $n^{1/3}$). This is approved prose, so a wording was **proposed to the author**.
3. Absolute local paths and scratch-session identifiers in audit records. **Fixed** by redaction: scratch paths are now `<scratch>`, the interpreter is `<venv>/bin/python`, the workspace is `<workspace>`, the repository is `<repository>`, and the home directory is `<home>`. Only path strings changed in the nine reports. `audit/reports/SHA256SUMS` was regenerated; the previous digests are in git history (commit edc46cd).
   - Found while doing this: 16 text extractions of third-party papers (arXiv/Hexagon/journal full texts, two with other authors' email addresses) were tracked under `audit/search/`. They are now untracked and gitignored, with digests appended to `audit/THIRD-PARTY-LOCAL.sha256`. They remain in the history already pushed to the private repository, so the history must be rewritten before the repository becomes public (author approval needed).

## 2026-12-15 — feedback item 2 approved; push authorized

- The author approved the qualified wording ("approved; push"). Applied identically in the abstract and the README introduction ("but at lengths $n\equiv4\pmod 8$ the numbers of rows …"); recorded as the third amendment in `audit/approved-prose-2026-12-15.md`. The PDF was rebuilt, and its new hash is recorded in VERIFICATION.md. The clean-extraction replay was repeated on the new commit (see `audit/reproduction.md`).
- Push authorized to the private repository. The history rewrite to drop the 16 third-party texts from earlier commits is not yet authorized.

## 2026-12-15 — claims addendum received

- `audit/claims-addendum.md`: the abstract and README sentence PASS and are identical; the README mixing bullet is PARTIAL with no error.
- Dispositions:
  - "P near $n^{1/3}$" in the approved abstract is informal: $P$ is $n^{1/3}$ times a negative power of $\log n$ or a $(\log n)^{-o(1)}$ factor, depending on the parameters. Sharpening, accepted as plain-language wording; the exact order is in the introduction.
  - Intro line 68 gives $P$ "of order $n^{1/3}(\log n)^{-o(1)}$", while [kline]'s main theorem uses $(\log n)^{-\varepsilon}$. Both are right, since this paper uses the parameters of [kline, Section 8] (Section 2 here). **Fixed** by saying "with the parameters of Section 2".
  - The README bullet omitted Proposition 13's conclusion. **Fixed** by adding the deficit range.
  - Proposition 12 did not state that the primes tend to infinity. It is implicit, because the arrays of Proposition 10 use Section 2's prime of order $w^{1/3}(\log w)^{-o(1)}$; **made explicit** in Proposition 12.
  - "Some such choice" (existence) where the proof gives probability tending to one: kept. It is weaker but correct.
- The paper was rebuilt (no warnings) and the new PDF hash recorded in VERIFICATION.md.

## 2026-12-15 — second outside feedback

- The reviewer confirmed local and private copies match at 3638ab3: 220 manifest entries, Python and Node transcripts, and a byte-identical fresh PDF. Still a provisional 4+.
- Introduction (line 76) still said "independent random signed permutations". **Fixed**: it now states the disjoint tail placement and the deficit bound, matching Proposition 12.
- A 7 pt overfull display in the proof of Lemma 5 is **fixed** by splitting it into two lines. The log now has no overfull boxes; one underfull bibliography line with a long URL remains.
- Git history: the 16 third-party texts and the unredacted reports are still in earlier pushed commits. Proposed fix is to replace the history with one fresh root commit of the current tree and force-push to the private repository. Awaiting author approval.

## 2026-12-15 — history replaced by one commit (author approved)

- The author approved ("yes"): squash the history into one commit, then delete and recreate the private repository with only that commit. This removes from GitHub the 16 third-party texts and the unredacted reports that were in earlier commits.
- The old history is kept on the local branch `pre-squash-backup` (tip 2e582d0), which is never pushed. The commits described above by hash (6d4226e … 2e582d0) are on that branch.

## 2026-12-15 — correction to the previous entry; fresh history review

- **Correction.** The previous entry says the repository would be deleted and recreated. That did not happen. The author declined the `delete_repo` permission and then chose "force push, no delete". The single commit 982302b was force-pushed to the existing private repository, with a lease on 3638ab3.
- At the author's request, a fresh reviewer examined the incident: `audit/reports/history-review.md`. Findings:
  - **Blocking before public:** GitHub still serves the pushed old commits by hash (6d4226e, f75db98, edc46cd, 9b1323c, 91120b4, 3638ab3), and the first three contain the 16 third-party texts and the unredacted reports. The repository's activity feed also records the force-push. Removing them needs the author: delete and recreate the repository, or ask GitHub Support to purge the unreachable commits. A full clone made by the outside reviewer at 3638ab3 probably also exists.
  - The current tree is clean. A scan of all 221 tracked files and the PDF streams found no email addresses, absolute paths, session ids or tokens. Nothing needed was lost in the squash; MANIFEST 220/220, report sums 10/10, `make verify` MATCH, and the PDF byte-identical.
  - D1: `priority/hex_api.json` was a Hexagon sign-in HTML page saved under a JSON name. It is now **untracked**, with its digest recorded.
  - D2: `audit/search/aim-026.md` was a copied problem-catalogue page with no recorded source. It is now **untracked**, with its digest recorded.
  - D3: the Hexagon RSS dumps (51 full abstracts each, licence not established) and two Hexagon API records (abstracts, author identifiers) are now **reduced** to titles, links, dates, categories and version fields. The full copies are kept locally as `*.full.*`, with digests recorded. The reduced RSS files are JSON but keep their `.xml` names, so the query logs still resolve. Zenodo search dumps are kept as they are: Zenodo publishes record metadata under CC0.
  - D4: relative links in the frozen inputs show local folder names, and line 31 names the tooling venv. These are cosmetic and accepted.
  - Fragile ignore rules: replaced with broad rules (`audit/search/**/*.txt`, `*.tex`, `*.md`, `*.full.*`) so that newly fetched third-party text is ignored by default.
  - Backup exposure: a local `pre-push` hook now refuses `pre-squash-backup` and any commit in its history. Tested with a dry run, which refused it.
- Commit hashes cited in earlier entries and in `audit/reproduction.md` (6d4226e, 4a51e7d, …) are from the squashed history. They are kept only on the local branch `pre-squash-backup`. The tree at the published root commit equals the tree at 2e582d0 plus this ledger and manifest.
- Root cause, from the review: ignore rules were per extension, and `pdftotext` output was saved as `.txt`. Examiners wrote real scratch paths into their reports. No privacy scan of file contents ran before the first push; `release_audit.py` checks identities, links and wording, not content. The outside reviewer, not the pipeline, caught it.

## 2026-12-15 — fresh repository

- On the author's instruction, the old private repository was renamed to `jeff-kline/prescribed-maximal-hadamard-sizes_DELETE_ME_` (still private, kept for the author to delete). A new private repository was created under the original name `jeff-kline/prescribed-maximal-hadamard-sizes`, and only `main` (982302b, 085d710) was pushed to it.
- Checked on the server: the new repository has one branch, two commits and no tags, and its activity shows only the branch creation. All six old pushed commits (6d4226e, f75db98, edc46cd, 9b1323c, 91120b4, 3638ab3) return HTTP 422 by short hash, and 6d4226e also by full hash. The old third-party file at `6d4226e` returns 404.
- The old history remains in the renamed repository until the author deletes it, and on the local branch `pre-squash-backup`, which the pre-push hook blocks.

## 2026-12-15 — old repository deleted; third outside feedback

- The author deleted `jeff-kline/prescribed-maximal-hadamard-sizes_DELETE_ME_`; the name no longer resolves. Old commits return HTTP 422 on the new repository. The history problem no longer blocks publication.
- Third outside feedback (still 4+): the reviewer confirmed 4fca81b passes the manifest, Python and Node checks, and rebuilds byte-identical. One correction: the note in `audit/reproduction.md` said the earlier replays differed from the current tree only in audit records, which was wrong because the paper, PDF and README had changed. **Fixed**: the note is corrected, and a fresh clean replay of 4fca81b is recorded (all checks pass; PDF abbf90dc…).
- The reviewer suggested GitHub About text. I proposed a wording to the author; About is not set until approved.

- About field set on the private repository with the approved text (recorded in `audit/approved-prose-2026-12-15.md`).

## 2026-12-15 — late outside feedback (two items)

- Lemma 11 (lem:bounded), marked-set step: "differ by $2b$" mixed the scales of $x$ and $y=2x$. The constant $v$ is in the $y$ scale, and two admissible constants differ by $4b$. **Fixed**; the conclusion is unchanged.
- Section 6.3: "an integral basis of $E$" was inaccurate. The five integer vectors span $E$ over $\mathbb Q$ but have rank 2 modulo 2 (reviewer). The cold check found the gcd of the $5\times5$ minors is 474735475232, so they are not a basis of $E\cap\mathbb Z^{32}$. **Fixed** in the paper and in the script's docstring. The certificate needs only a $\mathbb Q$-spanning set.
- Cold check `audit/reports/late-edits-check.md`: item 2 PASS. Item 1 PARTIAL: the checker read "forces both versions to be constant and unmarked" as false, using the global bound $|y|\le4b$. On the halves in question, which are off the reflected block columns, $|y|=2|z|\le2b$, and the clause is then true: the versions $y$ and $y\pm4b$ both lie in $[-2b,2b]$ only as the constants $\mp2b$ and $\pm2b$. This was the unstated step, now **made explicit** in the proof. Comma nit fixed.
- Rebuilt with no warnings or overfull boxes; the new PDF hash is in VERIFICATION.md; `make verify` MATCH.

## 2026-12-15 — cold check of the Lemma 11 marked-set paragraph

- `audit/reports/lemma11-check.md`: PASS, with no error or gap. A hand check plus a brute force over random halves (b = 2, 3, 4; half lengths 6 and 10; 48000 trials) found no second admissible constant giving a different marked set.
- Documentation items, not yet applied: D1, define "admissible" (including the range $[-2b,2b]$); D2, restrict the majority sentence explicitly to halves off the five reflected block columns; D3, spell out the counting arithmetic; D4, "the constant $v$" vs $v\in V$. Offered to the author.

## 2026-12-15 — Lemma 11 clarifications applied (author: "make the updates")

- The marked-set paragraph of Lemma 11 was rewritten with D1–D4 from `lemma11-check.md`: the level of a half is named, "admissible" is defined with the range $[-2b,2b]$, the argument is restricted to halves off the five reflected block columns, and the count is spelled out.
- Recheck `audit/reports/lemma11-recheck.md`: PASS, with no error, gap or missing hypothesis. Its documentation notes and dispositions:
  - D1: the statement now says "core marked sets".
  - D2: "shift" clashed with other uses, so the term is now "level", with the symbol $\xi$ ($\nu$ is already a middle index and the subscript of $L_\nu$).
  - D3: letter reuse ($s$, $u$, $c$, $b$) is clear in context; left.
  - D4: the count of exceptional halves is absorbed in the bound; left.
- The changes after the recheck are a rename only: shift/$s$ became level/$\xi$, and "marked sets" became "core marked sets". Checked by diff against the rechecked text.
- An intermediate global substitution briefly changed the three pre-existing $\nu$ in Sections 3 and 7; they were restored before the build. The diff against the last commit touches only the Lemma 11 statement and proof lines.
- Rebuilt: 17 pages, no warnings or overfull boxes; the new PDF hash is in VERIFICATION.md.

## 2026-12-15 — Paper I cited (author approved)

- Paper I was released as v1.0.0 with DOI 10.5281/zenodo.25249135, which resolves to Zenodo record 25249135. The author approved citing it with the proposed sentence. Added to the paper's earlier-work subsection (bibliography key `kline-deficits`), the README What-is-new opening and Earlier work (DOI links), and the P1 row of ADMISSION.md. The approved abstract and README introduction are unchanged.
- Cold check `audit/claims-paper1-citation.md`. Findings and dispositions:
  - Item 1, PARTIAL: "every deficit up to a constant multiple of $h$" in the README Earlier work and ADMISSION is false as read (1–7, 9–11 and 13 never occur). **Fixed** to "the deficits up to …".
  - Item 2 PASS: at $n=bh$ with $h$ a Hadamard order, Paper I contains Theorem 1, since $c\le1/64$.
  - Item 3, report only: the abstract and introduction do not mention the overlap; the credit is in the earlier-work section and the README What-is-new opening. Left, since the abstract is approved and its claims remain true for general $n$.
  - Item 4 PASS: bibliography entry and links. DOI resolution checked separately (HTTP 200).
- P1 note: Paper I was released before this paper, so publication order is preserved.

## 2026-12-15 — visibility commit (author: "make the visibility commit and push")

- The README status no longer says "Local". The ADMISSION header no longer says "local release candidate", and its repository paragraph no longer calls the repository private. Its wording now holds both before and after the author makes the repository public. No change to claims, paper or code.

## 2026-12-15 — repository made public (author: "make it public. add topics")

- `jeff-kline/prescribed-maximal-hadamard-sizes` was made public at `f9d637c`, after Paper I's v1.0.0 release (DOI 10.5281/zenodo.25249135). Topics: combinatorics, experimental-mathematics, hadamard-matrices, mathematics, partial-hadamard-matrices. Checked that the page and raw README load without signing in, and that the pre-squash commit 6d4226e returns 404.
- The author reported switching the repository on in Zenodo. The repository's webhook list was still empty when read after that report, so the tag waits for an active `release` hook.
- Release notes drafted outside the repository: a bold PDF link, then the abstract word for word. The only changes are `\eps` to `\varepsilon` and `--` to an en dash. GitHub render check: 24/24 math spans.

## 2026-12-15 — archived and admitted (author: "tag and release v1.0.0"; admission bundle "approved")

- The tag `v1.0.0` (annotated, noreply tagger) points to 5f5b7f6. The GitHub Release was created, and Zenodo record 25249694 was published (version DOI 10.5281/zenodo.25249694, concept 10.5281/zenodo.25249693). The Zenodo file is byte-identical to the GitHub zipball pinned before the release. On its extraction, `make verify` prints MATCH, two `make paper` runs give the tagged PDF, and every manifest digest checks. Archived-state audit: 11 pass.
- Site entry (approved text) pushed as jeff-kline.github.io c07a8d3. The Pages build was verified and the live entry read back (title, blurb, repository link, version DOI).
- Living records: README status and a Citation section; CITATION.cff with the DOI and release date; the title page with the version and DOI (rebuilt); the ADMISSION verdict, R1 PASS and the repository paragraph; a CORRECTIONS versions entry; VERIFICATION with the living and tagged PDF hashes.
