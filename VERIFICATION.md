# Reproducing the paper

From the repository root run `make verify PYTHON=/path/to/python3`. It needs make and Python 3.9 or later, standard library only, and runs on one core in about 7 seconds. Run Python with assertions enabled (no `-O`); the scripts refuse to run otherwise. The output is compared with the [expected transcript](code/checks/expected.txt) and the target prints `Verification transcript MATCH`.

- [`code/seed_pair_check.py`](code/seed_pair_check.py) checks the arrays $C_8$ ($24\times32$) and $C_{19}$ ($13\times32$) of Section 6.3, read from [`code/data/seed-pair-8-19.json`](code/data/seed-pair-8-19.json): orthogonality, rank 32 modulo $p=1000003$, the two modular relations, and that no $\pm1$ vector $x$ has $u_1x\equiv u_2x\equiv0\pmod p$, by comparing the $2^{16}$ signed half sums of each half of the coordinates. Section 6.3 of the paper proves that this modular statement implies that $\ker C_8+\ker C_{19}$ contains no $\pm1$ vector. The script also checks the coin counts: every integer from 126 on is $8a+19b$, and 125 is not.
- [`code/kernel_sum_exact.py`](code/kernel_sum_exact.py) checks the same kernel-sum statement without modular arithmetic: it computes the intersection of the two row spaces (dimension 5) by exact rational elimination and tests every $\pm1$ vector against it by meet in the middle. A control deletes a row of $C_{19}$ and must find a $\pm1$ vector.
- [`code/barrier_enumeration.py`](code/barrier_enumeration.py) enumerates all 4096 Walsh–Paley blocks in each of the 32 classes $P\equiv1\pmod 4$ modulo 128, lists the ordered pairs $(E,F)$ meeting the necessary congruences of Lemma 18 (5120 pairs, 64 with $E=D_2$), and checks the conclusion of Theorem 3 for each. A control without the shift by 4 must fail.
- [`code/local_checks.py`](code/local_checks.py) checks finite ingredients: the pivot table of Section 2 at $P=5,13,17$; the Walsh facts used in Proposition 12 for orders 2, 4, 8 and 16; the residue choices of Section 2 and $\gcd(\mu,\omega)=1$ for $g=8,16,32,64$; and the coin counts of Section 6.2.

The asymptotic arguments are proved on paper. The scripts check finite facts only.

`make verify-node` runs the five original Node.js checks of the working notes, kept unchanged in [`code/node/`](code/node/), and compares their output with [`code/checks/expected-node.txt`](code/checks/expected-node.txt). They are optional and need Node 18 or later. They overlap with the Python checks (the barrier enumeration gives the same counts in both languages, and the pivot table and Walsh counts agree) and add finite checks of local reflection layouts (`check-reflection.mjs`, 336 layouts with small exceptional lists) and arithmetic controls. In `check-redirect.mjs`, the 128 "scalar Gram" checks of the redirected widths are arithmetic identities that hold by construction; only the nonnegativity and width bounds can fail there. `check-reflection.mjs` takes the list of blocks $Q_0-2I_t$ from the working note rather than deriving it; Lemma 6 of the paper derives it from Young's construction.

Run `make paper` to rebuild [the PDF](paper/main.pdf) with pdfLaTeX (packages geometry, amsmath, amssymb, amsthm, fancyhdr, xcolor, microtype, hyperref), using three passes and a fixed timestamp. Two builds give identical bytes.

The release manifest gives SHA-256 digests of the tracked files. Run `shasum -a 256 -c MANIFEST.sha256` in an extracted candidate to verify them. [Manifest](MANIFEST.sha256)

## Candidate record

The working notes and inputs given to the reviewers are frozen in [`audit/inputs/`](audit/inputs/) with SHA-256 digests ([proof examinations](audit/INPUTS-2026-12-15.sha256), [assembled paper](audit/inputs/assembled.sha256)). Copies of Young's TeX source and the third-party papers downloaded during the priority search are not redistributed; their digests are in [`audit/THIRD-PARTY-LOCAL.sha256`](audit/THIRD-PARTY-LOCAL.sha256). The living reading copy `paper/main.pdf`, whose title page carries the version DOI, has SHA-256 `861ecb1e0ac0ddff5fb89698c9a64c7f0221cca5de8f9cee1e67ceff956cbcb7`. The tagged v1.0.0 copy, without the DOI, has SHA-256 `9c0fb3fd40e1d002937687e65905c38ab5ca082c8eba8b0422c5ec2675c7e60a`.

No Lean formalization accompanies this paper. The Lean code of Kline's earlier paper (doi:10.5281/zenodo.25221567) concerns that paper's results and does not cover Theorems 1 and 3 here.
