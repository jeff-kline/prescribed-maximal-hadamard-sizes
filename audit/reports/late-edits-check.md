# Late-edits check

## 1. Lemma lem:bounded, marked-set paragraph: PARTIAL

Scales: PASS. z in [-b,b], x half-integers up to 2b, y=2x up to 4b. The set |z|<b off the reflected fours is |x|<b, which is |y|<2b. Unmarked therefore means |y|=2b. Two constants differ by 0 or 4b. All of this matches eq:shape (y = S^T e/4 + v, v in V, V constant on halves).

Nonzero set: PASS. A strict majority of y=0 pins the constant, because two distinct constants have disjoint zero sets.

Set |y|<2b: the conclusion is true, but one clause is an error (justification only). Let c' = c+4b, with c, c' both admissible for the same e. Admissibility means |known+c| <= 4b and |known+c'| <= 4b at every position of the half. So known+c lies in [-4b,0] everywhere. The positions with |y|=2b are then exactly those with known+c=-2b, under both constants. Hence the two versions have the SAME marked set, and that is why it is determined. The claim "forces both versions of the half to be constant and unmarked" is false. Only the marked set is forced equal. Other positions of the half may take any values in (-4b,0) and be marked in both versions. The conclusion still holds, and the count is unaffected.

Suggested fix: replace the clause by "the range |y|<=4b of both versions then forces known+c in [-4b,0] at every position, so both versions have the same marked set, namely the positions where known+c != -2b."

Minor (documentation): state that a half has length 2P and that the majority step needs 2P > 2*(P-1), which holds. Also say that "marked" on a half counts core positions only.

## 2. Section 6.3 sentence on kernel_sum_exact.py: PASS

Computed with ~/.venvs/claude/bin/python, importing the script's own functions:
- dim E = 5.
- The five integer vectors have rank 5 mod 3, rank 5 mod 5, but rank only 2 mod 2.
- The gcd of the 5x5 minors is 474735475232, not 1.
- So they span E over Q and are NOT a basis of E ∩ Z^32. The sentence is accurate.

The logic does not need a lattice basis. Orthogonality to a Q-spanning set is the same as orthogonality to E, and (ker A + ker B)^perp = rowA ∩ rowB = E. The script tests "no sign vector x with Wx=0" for W the spanning set, which is exactly "no sign vector in the kernel sum".

The docstring says the same thing: "spanning E over Q, not necessarily a basis of the lattice of integer vectors in E".

Documentation nit: in main.tex the sentence lacks a comma before "and checks by the same splitting". The docstring line wrapping is awkward.
