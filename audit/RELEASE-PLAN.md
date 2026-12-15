# Release plan: Prescribing the size of maximal partial Hadamard matrices (Paper II)

State: DRAFT, 15 December 2026. Local preparation only. Nothing committed, frozen or published.

## Sequence

This follows the author's standard prose-first release prompt and the Paper II handoff (`reviews/maximal-spectrum-2026-12-14/paper-ii-release-handoff.md`).

1. Preflight, source access, GitHub priority searches by the coordinator. Done (below).
2. Prose checkpoint: title, abstract, paper introduction, README opening, obstacle and reach. **Waiting for author approval.** No audit is dispatched, nothing is frozen or committed before approval.
3. Fresh, process-separated audits (seven lanes below), each writing one report under `audit/reports/`.
4. Integration, `audit/ledger.md`, full paper, standard-library Python `make verify`, optional `make verify-node`.
5. Local candidate: paper, README, references, CITATION.cff, AI disclosure, evidence, manifest, verification record, `audit/claims.md`, `audit/reproduction.md`. Stop before any push, tag, archive, DOI or site change.

## Action ownership

| Action | Owner | Authorized |
|---|---|---|
| Local edits, tests, local commits | coordinator | local edits yes; candidate commit only after prose approval |
| Any push, repository creation, visibility | author | no |
| Tag, GitHub release, Zenodo/DOI | author | no |
| Site entry | author | no |
| Outreach, email | — | never (handoff) |

## Preflight record (15 December 2026)

- `OUT` was unused; created with `git init` (no commits). Paper I workspace (`maximal-hadamard-deficits_release`) read only for status: draft for 1.0.0, no commits, no DOI. Not modified.
- PREV clean on `main` at `d5d1eb6`, tag `v1.0.0` present; version DOI 10.5281/zenodo.25221567.
- `node` is not on PATH. The handoff sanity check was run with Node v24.24.0 bundled with the Codex desktop app. All source hashes in `pass-5/6/7-sha256.txt` OK. All six checks passed with the expected output: certificate for (8,19) among the seven pairs, 64 supports for deficit 37, transfer check, pivots at P=5,13,17, Walsh orders 2,4,8,16 (mixed counts 0,8,240,65504), 336 local layouts, 5120 congruence matches with 64 direct, 128 scalar controls. The `check.mjs` list of uncovered deficits concerns an older construction only.
- SHA-256 of the governing notes at the time of drafting: reflection.md a02df87b…, prime-quarter.md 6c72b6d0…, mixed-primes.md 44803bc9…, partial-basis.md 45dfacbd…, redirect.md f680e5f3…, spectrum.md 44c370e4…, certificates.json 75845fcf…, young-2612.12372v1.tex df8b5a83….

## Source access

| Source | Access | Note |
|---|---|---|
| Young, arXiv 2612.12372 | v1 local TeX; arXiv API 15 Dec returns v1 only (2026-12-08) | `audit/search/young-arxiv.xml` |
| Young, hexagon 2612.00752 | v1 only (API, 15 Dec) | `audit/search/hex-2612.00752.json` |
| Kolpakov, hexagon 2612.00445 | now **v3** (2026-12-10); PREV cited v2 | check that the cited items (eq. (2), Lemma 5, paragraph before Lemma 8) are unchanged in v3 |
| Koukoulopoulos 2015, Thm 1.3 | open author PDF | used as in PREV |
| PREV paper and `audit/PRIOR-ART.md` | local | read |
| Beder 1998 | publisher preview only (as in PREV) | **ask author for full text** |
| Bulutoglu–Kaziska 2009 | publisher preview only (as in PREV) | **ask author for full text** |
| Verheiden 1978 | full text read for PREV | quoted only |
| Craigen–Faucher–Low–Wares 2013 | full text read for PREV | credited |

## GitHub searches by the coordinator (15 December 2026)

Logged in `audit/search/gh-code-2026-12-15.tsv` with raw JSON. Repository search "partial hadamard" (sorted by update) lists PREV and three counting repositories (lluiseriksson/partial-hadamard-quadratic-c23c, teobanica/041, chinmayhegde/lea-hadamard, damek/counting_hadamard); none concerns maximal sizes. Code search: "Beder hadamard", "Bulutoglu Kaziska", "maximal partial Hadamard", "unextendible hadamard", "partial Hadamard deficit", "prescribed deficit hadamard" and others returned no hits; "row-Hadamard" returned 11 unrelated hits. **Limitation:** the positive controls "Kolpakov hadamard" and "partial-hadamard-two-thirds" also returned 0, although PREV contains both strings, so code-search negatives here carry little weight. An initial burst was rate-limited (HTTP 403) and rerun at 8-second spacing. The open-problem entry `MColbrook/AIM problems/026` (Hadamard conjecture, all orders) does not concern maximal sizes.

## Obstacle and reach (idea-generator gate 12)

**Obstacle.** Beder (1998, Section 2) asked which numbers of rows a maximal set of length $n$ can have; Bulutoglu and Kaziska (2009) answered only by tables for $n\le64$; the question is open in both texts (preview level for both). The specific obstacle the mechanism overcomes is named in Kline's PREV (Sections 7 and 7.2): the maximal arrays change size only by whole groups of $4P$ rows, which reaches at most $n^{1/3}(\log n)^{2\varepsilon-1+o(1)}$ sizes in the window at $n\equiv4\pmod 8$. A second, general obstacle: deleting rows from a maximal set normally destroys maximality, since the deleted rows can be put back. No third-party text found so far names either step as an obstacle; the cited open question is third-party, the step-size obstacle is the author's own. Status: **PARTIAL** (third-party citation is for the question, not for the step).

**Reach.** MISSING as an independent application. Checked candidates:
- Maximal binary codes of length $n$ and minimum distance $n/2$ (adding negatives of rows): every size $2(n-d)$ with $d$ in the range. This is an equivalent reformulation (a word at distance at least $n/2$ from both $x$ and $-x$ is orthogonal to $x$), not a separate problem.
- The reflection step as a reusable lemma (maximality survives reflecting four columns and discarding spoiled rows when no subset of reflections cancels on fewer than $4g$ rows and an energy bound holds) applies to any array with the congruence and energy structure of Section 1 of reflection.md; no second named problem was checked.
- Paper I's question (fixed deficits at some length) is a different question and does not use the mechanism.

Author decides: proceed on the standalone merits (recommended: the principal theorem answers a posed question in a strong form) or hold while a bounded reach check runs.

**Concrete instances.** No finite instances are claimed. The theorem is asymptotic and the threshold for "sufficiently large" is not made explicit.

## Scope recommendation

Keep Theorem 3 (the wider barrier) in this paper as a secondary result in its own section, separated from Theorem 1 in the abstract ("Separately"). Reason: it answers the question the main theorem leaves open at its lower end (why the window starts near $n^{2/3}$ for this family) and shares the block algebra and notation. Alternative: a short companion note; the paper would lose the explanation of its lower endpoint, the note would lose the setting. Theorem 1 does not depend on Theorem 3.

Cross-reference to Paper I: Paper I is a draft without DOI. The draft introduction says only that fixed deficits are "a different question, not treated here", without a citation. If Paper I has a version DOI before this candidate is frozen, add a citation; that is a material prose change and needs approval.

## Gates

| Gate | Status | Open items |
|---|---|---|
| P1 | OPEN | priority lane; full texts of Beder and Bulutoglu–Kaziska; Kolpakov v3 check; arXiv, Hexagon, aiXiv, Zenodo, OpenAlex/Semantic Scholar citation trails of Young, Kolpakov, Beder, Bulutoglu–Kaziska |
| A1 | OPEN | prose approval; full paper; claims audit; end-to-end read |
| R1 | OPEN | Python `make verify`, `make verify-node`, CITATION.cff, CORRECTIONS.md, ADMISSION.md, VERIFICATION.md, manifest, clean-extraction build |

## Model routing (proposal, to confirm at the checkpoint)

- Coordinator: Claude Opus 5.5 (`claude-opus-5-5`), this session, fresh for Paper II; session effort as configured by the author.
- Proof examiners (core, reflection, mixing, high-divisibility, barrier, certificates): separate fresh Claude agents, high effort, given only the named sources and neutral questions. Recommended model: Opus 5.5. Fable (the top tier) is reserved for a specific step that stays unresolved after a first report.
- Priority search and source collection: Sonnet, medium effort; coordinator reads central sources and interprets.
- Reproduction and packaging (Python port, corrupted-input tests, clean extraction): Sonnet, medium effort, fixed acceptance tests.
- No Codex/ChatGPT lane is set up from this session; if the author wants cross-provider examiners, standalone briefs can be written instead and those reviews marked pending.

## Audit lanes (after approval)

| Report | Inputs |
|---|---|
| `audit/reports/core.md` | Young v1, PREV, prime-quarter.md, mixed-primes.md §1, reflection.md §1 |
| `audit/reports/reflection.md` | reflection.md §§2–5, Young v1 §3, PREV |
| `audit/reports/mixing.md` | reflection.md §6, mixed-primes.md §§2–3 |
| `audit/reports/high-divisibility.md` | partial-basis.md, PREV, spectrum.md, certificates.json |
| `audit/reports/barrier.md` | redirect.md, Young v1, PREV §2 |
| `audit/reports/certificates.md` | certificates.json, check.mjs, spectrum.md, check-reflection.mjs, check-redirect.mjs |
| `audit/reports/priority.md` | search brief only |
