# Claims check: citation of Paper I (doi:10.5281/zenodo.25249135) in Paper II

Checked against Paper I v1.0.0 source (thm:global, thm:forbidden, thm:window).

## 1. Statements about Paper I: PARTIAL

Verified correct against Paper I:
- "positive deficits ... exactly 8, 12 and every integer from 14 on" matches thm:global (positive integers d occurring are exactly 8, 12, d>=14).
- "each occurring at every sufficiently large power of two" matches thm:global ("length 2^k for every sufficiently large k").
- Lengths 28h, 32h, 36h, 40h with bounds 16h, 19h, 21h, 23h and list "0, 8, 12, integers 14 to bound" match thm:window pairs (28,16), (32,19), (36,21), (40,23). "For every Hadamard order h" is correct; Paper I includes h=1 and h=2 as Hadamard orders, so nothing is lost (h=1,2 are Hadamard orders).
- Bibliography entry (title, version 1.0.0, DOI) matches (see item 4).

Defects:
- documentation / sharpening (README.md:25 and ADMISSION.md:9): "every deficit up to a constant multiple of h" (README) and "every deficit up to a constant multiple of $h$" (ADMISSION P1 row). Read literally this is false: deficits 1-7, 9-11, 13 do not occur at all, and 0 is not positive. Paper I says "exactly 0, 8, 12 and 14..Mh". paper/main.tex:99 and README.md:13 state it correctly. Suggested fix: "every deficit that can occur, up to ...", or "all the deficits that occur".
- documentation (README.md:25): "Kline determined the deficits that occur over all lengths, each at every sufficiently large power of two" is fine, but "each" could be misread as "at every large length"; Paper I itself warns (below thm:global) it does not say each occurs at every large multiple of four. Paper II's wording is acceptable; optional.
- No overstatement of Paper I's range: "constant multiple of h" (16h..23h) is exact in spirit.

## 2. "At those lengths this contains Theorem 1" (main.tex:99, README.md:13): PASS with a scope note

- Constant: main.tex:364 gives c = min(tau_1, kappa, tau_2, 1/4)/16 <= 1/64. At n = bh, d <= cn <= n/64 < (M/b) n for all four pairs (smallest M/b = 16/28 > 1/64). So the upper end of Theorem 1's range lies inside Paper I's window.
- Lower end: d >= n^{2/3}(log n)^eps > 14 for large n, so d is not in {0,8,12} and lies in [14, Mh]. Every such d is a deficit in Paper I's list. So containment holds for all sufficiently large n of the forms 28h, 32h, 36h, 40h with h a Hadamard order. Correct.
- Scope note (documentation): "those lengths" means n = bh with h a Hadamard order, not all multiples of 28 etc. (e.g. 84 = 28*3 is not covered). The sentence says "for every Hadamard order h" immediately before, so it is clear enough; one could add "with h a Hadamard order". Also, at these lengths a Hadamard matrix of order n exists (Kronecker product), so Paper II's remark "no Hadamard matrix of order n is assumed" is vacuous there; not a defect.

## 3. Other surfaces: PARTIAL (report only; abstract and README introduction are author-approved)

- gap, abstract (main.tex:39) and README intro (README.md:7): the abstract and intro say "We show ... every sufficiently large multiple of four n" with no mention of Paper I. Since Theorem 1 is contained in Paper I at lengths 28h..40h (including all large powers of two via b=32, h a power of two), a reader of the abstract alone gets no hint of the overlap. Label: author-approved text, not changed here; the Earlier work paragraph carries the credit correctly.
- gap, introduction (main.tex:45): "Our main result prescribes the deficit exactly" and the Kline paragraph do not cite Paper I. The credit is only in Section "Earlier work and credit". Acceptable if the author wants a late credit; an earlier forward reference would help.
- gap, What-is-new bullet "Every deficit in a long range (principal result, Theorem 1)" (README.md:16) and Corollary 2 bullet: no hedging about Paper I. Novelty is in the lengths not of the form bh with h a Hadamard order (most n, e.g. every n not divisible by 7, 8, 9 or 10 in the right way) and in the approach not assuming a Hadamard factor. Corollary 2 is also implied at the Paper I lengths. The first README paragraph (line 13) does state the overlap, so overall acceptable.
- README.md:5 status line mentions only the sequel (doi:...25221567), not Paper I; documentation only, optional.
- ADMISSION.md:9 P1 states "At those lengths it contains Theorem 1" and that the author accepted P1 as PARTIAL: consistent.
- CITATION.cff has no references block; Paper I is not listed. Not an error; optional to add.

## 4. Bibliography entry and README link: PASS

- main.tex:442: "J. Kline, Which deficits occur for maximal partial Hadamard matrices?, version 1.0.0 (2026). doi:10.5281/zenodo.25249135". Title matches Paper I's pdftitle and its header "Version 1.0.0".
- README.md:13 and README.md:25 link https://doi.org/10.5281/zenodo.25249135, same DOI. Label "[Kline, deficits (2026)]" is consistent with the list.
- Not verified: that the DOI resolves, and the "released 15 December 2026" date (no network check done).
