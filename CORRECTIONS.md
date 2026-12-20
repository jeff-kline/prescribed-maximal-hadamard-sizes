# Corrections

For a mathematical correction, identify the theorem, corollary, lemma or section and the lengths $n$ affected (for example $n\equiv4\pmod 8$, $n=bw$ with $b\in\lbrace 2,4,8,16\rbrace$, or $128\mid n$). For a priority correction, identify the earlier result, its source and a page or theorem number. Cite the manuscript date or public release version so that the affected claim can be located.

After publication, report a correction through the repository issue tracker and give the affected version. Confirmed prior art warrants a dated change to attribution. For a proof error the author will identify the affected result and parameters, publish a correction or withdrawal and link it to the original record. Each replacement version will identify the version it supersedes. Earlier tags and archived files retain their original contents.

## Versions

- 1.0.0: admitted 15 December 2026; tag `v1.0.0` (commit 5f5b7f6), version DOI [10.5281/zenodo.25249694](https://doi.org/10.5281/zenodo.25249694). The tagged reading copy carries no DOI on its title page and reads "Draft, December 15, 2026"; the living copy shows the version and the DOI.
- 1.1.0: admitted 15 December 2026; tag `v1.1.0` (commit 236c88a), version DOI [10.5281/zenodo.25257488](https://doi.org/10.5281/zenodo.25257488). The tagged reading copy carries no DOI on its title page and reads "Draft" in its running head (as does the 1.0.0 copy); the living copy shows the version and the DOI. Adds a Lean 4 formalization (`lean/`, `make lean`) of Lemma 14 in a general form, of Proposition 17 through a single-vector certificate (`code/data/prop17-single-vector.json`), and of abstract forms of single steps of Sections 2–6, described in a new paragraph at the end of Section 7, a sentence after Proposition 17, a sentence of the abstract and the README. No theorem or proof changed.

## Correction (December 20, 2026)

Version 1.1.0 stated, in the paragraph on formal verification at the end of Section 7 of the paper, that Lean checks the step of Lemma 11 that a half with fewer than $P$ marked positions has an admissible level. Lean (`admissible_of_few`, `lean/PrescribedMax/Level.lean`) checks that step only for a level whose entries are bounded by $2b$ and at which fewer than half of the positions are marked; that the halves meet these two conditions is proved on paper only. We found this during our own review on December 20, 2026; it was not reported to us. We are correcting the record. The living copy of the paper states the step as Lean checks it and ends with a dated correction; the README already described it correctly. No theorem, proof or computation changes, and the tagged version 1.1.0 is unchanged.
