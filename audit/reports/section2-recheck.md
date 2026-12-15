# Section 2 re-check (sec:core): process-separated examination

Examiner: cold, no prior context. Read-only except this file.
Paper: `paper/main.tex` (lines 101-181). Sources compared: [kline] = `partial-hadamard-two-thirds_release/paper/main.tex` (Sections 3-6, 8); [young] = `reviews/young-algebra-enlarge-2026-12-09/young-2612.12372v1.tex` (it has three sections: 1 Introduction, 2 Proof of Theorem 1, 3 Proof of Lemma 2).

Computations: `<scratch>/range_check.py`, run with `<venv>/bin/python`. It does two things. (a) For N = s_1/32 = 16..399 it enumerates {8a+19b : a,b ≥ 0, a+b ≤ N}. (b) It recomputes how the pivot table's types act on each mode. The repository's `code/local_checks.py` was not rerun.

## Summary of verdicts

| Item | Verdict | Defects |
|---|---|---|
| Pivot-table paragraph (margins, ⌊M/(10P)⌋ cells, table of zero/pivot types) | PASS | D1 documentation |
| Lemma 4 (lem:two) and proof | PASS | none (D6 documentation, optional) |
| B_1 construction and the deficit range 126 … 19s_1/32 − 180 | PASS | none (range verified sharp at both ends) |
| Choice of s_1 and range check for s_1 − h + l | PARTIAL | D2 error (minor, conclusion true) |
| Equation (eq:gap) | PASS | none |
| Lemma 5 (lem:base), reduction to x ∈ V or x = ±Sᵀe_i + v | PASS | none |
| Lemma 5, "Uniformity" | PARTIAL | D3 gap (minor, fillable) |
| Lemma 5, "One exception" | PASS | none |
| Lemma 5, "No exception", including the display | PASS | D4 documentation |
| Lemma 5 overall | PASS (after D3 is filled) | |
| Citations in Section 2 | PASS | D1, D4, D5 documentation |

**Overall verdict for Section 2: PASS.** None of the defects invalidates a lemma or the way Lemma 5 is used in Section 4. Two repairs are needed: D2 corrects a false intermediate inequality whose conclusion is true, and D3 adds one sentence to complete a counting step. D1, D4 and D5 are documentation.

---

## Q1. Pivot table and multiplicities

Quoted text: "In [kline, Section 4] the Paley types $F_i\otimes U\pm F_j\otimes I_P$ receive multiplicities from a nonnegative integer table with row margins $x_i$ and column margins $y_j$, where $x_i\sim M/P$ for every $i$, $y_0,y_1=o(M/P)$ and $y_2,y_3\sim2M/P$ …"

Check against [kline, Section 4] ("Nonnegative multiplicities"):
- $x_0,x_1\in(M/P-P,M/P]$, so $x_0,x_1\sim M/P$. For $x_2,x_3$, [kline] states "The last two $x_j$ equal $M/P-2M/(P(P+1))+O(P)$", so they are also $\sim M/P$. Verified.
- $y_j=M-Px_j-4u_j$ with $u_0=u_1=0$. For $j=0,1$ this gives $0\le y_j<P^2$ (stated explicitly only in [young, Section 2]: "For $j=0,1$ we have $0\le y_j<P^2$"). Section 2 gives $P^3/M=O(g^{-4})$, so $P^2=o(M/P)$. Verified.
- [kline] states $y_j=2M/(P+1)+O(P^2)\sim2M/P$ for $j=2,3$. Verified.
- Row versus column convention: [young, Section 2] gives the type $F_i\otimes U\pm F_j\otimes I_P$ multiplicity $r_{ij}$ and calls $x_j,y_j$ the row and column sums of $(r_{ij})$. Expanding the Gram confirms this: both signs together give $8F_i\otimes(PI-J)+8F_j\otimes I$, so $x$ weights the $U$-part and $y$ the $I$-part. This matches (counts), $Px_j+y_j+4u_j=M$. The convention is therefore correct. Only the margins enter the Gram, so "any nonnegative table with these margins may be used" is correct. [kline, Section 4] does not spell out the convention; [young, Section 2] does (D1).

Reserving cells: each row margin loses $2\lfloor M/(10P)\rfloor\le M/(5P)$ out of about $M/P$. Columns 2 and 3 each lose $4\lfloor M/(10P)\rfloor\le 2M/(5P)$ out of about $2M/P$. Both totals fall by the same amount, so the remaining margins are nonnegative with equal sums, and a nonnegative integer table exists (northwest-corner rule). Verified.

"each of these eight cells has multiplicity $\gg M/P\asymp q$": in [young, Section 3], $q=1+2(\ell+\sum_\nu l_\nu)$ and the Paley lists contribute $2\sum r_{ij}=2E\approx8M/P$, so $q\approx16M/P$. Cross-check: $h=2qK\approx32KM/P\approx n/(4P)\approx N_P$, consistent. Verified. In Young's layout each list occupies consecutive exponents in $[1,(q-1)/2]$, so a type of multiplicity $\gg q$ occupies $\gg q$ consecutive offsets. That is what the flank radius $\eta q$ needs, with $\eta$ an absolute constant (roughly $\eta\le1/320$ suffices).

Table of types: type $ij$ acts on mode $k$ as $4\delta_{ik}U+4\delta_{jk}I$. The script confirms:

| mode | zero type | action | pivot type | action |
|---|---|---|---|---|
| 0 | 12 | 0 | 02 | 4U |
| 1 | 03 | 0 | 13 | 4U |
| 2 | 33 | 0 | 32 | 4I |
| 3 | 22 | 0 | 23 | 4I |

These are exactly the eight cells of columns 2 and 3, all distinct. Verified.

What Lemma 4 needs, and whether the paragraph supplies it:
1. A zero type that annihilates each mode exactly. Supplied.
2. A pivot type invertible mod $m$ on that mode: on the zero-sum module for modes 0 and 1, since $U^2=PI$ there and $\gcd(P,m)=1$; on the whole module for modes 2 and 3. Supplied.
3. Enough multiplicity to flank a singleton at radius $\eta q$ while keeping $u\in[\eta q,q/2-\eta q]$, so that $2u\in[2\eta q,q-2\eta q]$. Supplied.
4. A bounded number of extra lists, so the count of $o(k)$ shifts is unchanged. Supplied.

Splitting off a singleton keeps the sum of Grams unchanged. Verified.

Verdict: **PASS.**

**D1 (documentation).** The row and column convention, and the bound $0\le y_0,y_1<P^2$, are stated in [young, Section 2], not in [kline, Section 4]. Cite [young, Section 2] next to [kline, Section 4], and note that $y_0,y_1<P^2=o(M/P)$ because $P^3/M=O(g^{-4})$.

## Lemma 4 (lem:two)

Step-by-step check:
- "$S\Tr\Pi b=\Pi S\Tr Sx=n\Pi x\equiv0\pmod m$". $S\Tr$ preserves $V$ and $V^\perp$, so it commutes with the orthogonal projection $\Pi$. $S\Tr S$ equals $n$ on $V^\perp$. $\Pi$ has denominators dividing $2P$, which is a unit mod $m$. Verified.
- On modes 0 and 1, $\Pi$ removes the spatial mean; on modes 2 and 3 it changes nothing, because $f_2,f_3$ are balanced on each half. So "On modes 0 and 1 the spatial part of $\Pi b$ lies in the zero-sum module" is verified. $R$ preserves each mode, since Walsh characters are eigenvectors of translation, and the block algebra commutes with the mode projections.
- Restricting to outputs at $\mathrm{supp}-u$: a word at exponent $w$ feeds outputs from inputs at $o\pm w$ and $o\pm w+q$. Exponents lie in $[1,(q-1)/2]$, $u\in[\eta q,q/2-\eta q]$ and $a<\eta q$. Every case was checked mod $2q$. The only exponents that contribute are those within $a$ of $u$, entering through $+w$ and $q+w$. These are the pivot and the zero-type flank. The terms $z^{u}$ and $z^{-q}z^{u}$ draw from $\mathrm{supp}-2u$ and $\mathrm{supp}-2u+q$, which are disjoint from the support because $2u\in[2\eta q,q-2\eta q]$ and $a<\eta q$. Offsets $0$ and $q$, and the exceptional exponents $1,\dots,\ell<u-\eta q$, do not reach. The symmetric statement holds at $\mathrm{supp}+u$. Verified.
- $M_1$ and $M_2$ are invertible mod $m$. $H_U$ restricted to a mode is $H_U^0$ or $H_U^1$ (because $e_b$ acts as $0$ or $I$), a symmetric Hadamard matrix of order $g$. So $(H_U|_{\rm mode})\otimes W_k$ has Gram $KI$, and $K$ is a power of two. The multiplier $4U$ on the zero-sum module has $U^2=PI$; otherwise it is $4I$. Verified.
- The two equations $(\pm I\otimes M_1\Tr+z^{-q}\otimes M_2\Tr)y'=0$ subtract to $2(I\otimes M_1\Tr)y'=0$. Verified, and the remark that both equations are needed is correct.

Verdict: **PASS.**

## Deleting whole groups: B_1, choice of s_1, range check (Q2)

**B_1 construction.** Rows $c\otimes w_i$ are orthogonal because $\langle c\otimes w_i,c'\otimes w_j\rangle=\langle c,c'\rangle\langle w_i,w_j\rangle$. The deficit is $8a+19b$. The text says "takes every integer value from $126$ to $19s_1/32-180$ with $a+b\le s_1/32$".

Proof sketch, with $N=s_1/32$:
- For $D\le 8N$, use the Frobenius number of 8 and 19, which is 125; then $a+b\le D/8\le N$.
- For larger $D$, set $c=N-a-b$. The condition becomes $11a+19c=19N-D$. The Frobenius number of 11 and 19 is 179, and $a+c\le(19N-D)/11\le N$.

The brute force over $N=16,\dots,399$ found no failures. Both endpoints are sharp: 125 is missing and $19N-179$ is missing. **PASS.**

**Choice of s_1.** [kline, Section 4] states: "Take $s_0=p+1$ and *every* integer $s_1$ in $[N_P,N_P+\Delta_P/4]$ congruent to $32Kx_1+\rho_1$ modulo $4tK$". So "ranges over an interval $[N_P,N_P+\Delta_P/4]$ in steps of $4tK$" matches. $\Delta_P/(tK)=n/(t^3K)\asymp g^4$, so the subinterval $[N_P+\Delta_P/8,N_P+\Delta_P/4]$ contains $\asymp g^4$ admissible values. $b_1>0$ holds for every value in the window, by [kline]'s estimate $32Kx_1+\rho_1-N_P\sim2\Delta_P$. Also $g\mid s_1$, and $32W\mid g$ makes $s_1/32$ a Hadamard order. Consistent. Lower end: $h\le N_P$ because $t(N_P-h)=s_0+s_1-2N_P\ge0$, so $s_1-h\ge\Delta_P/8\ge126$. Verified.

**D2 (error, minor; the conclusion holds).** The text says: "and $s_1-h+l\le\Delta_P/4+\tau h\le19s_1/32-180$ for $\tau$ small."

The first inequality is not justified and can fail. From $t(N_P-h)=s_0+s_1-2N_P$ we get
$s_1-h=(s_1-N_P)+(s_0+s_1-2N_P)/t$. When $s_1$ is near $N_P+\Delta_P/4$ this exceeds $\Delta_P/4$ by up to $(3\Delta_P/8+1)/t$, because $h<N_P$.

The final range still holds for every $1\le l\le\tau h$. One repair uses [kline, Section 5], $s_j\le35N_P/32$ and $h\ge61N_P/64$:
$s_1-h+l\le(9/64+\tau)N_P\le 19N_P/32-180\le19s_1/32-180$
for $\tau\le1/4$ and large $n$. Another is to write $\Delta_P/4+\Delta_P/t+\tau h$ in place of $\Delta_P/4+\tau h$.

"The deficit becomes $d_0+4Pl$": $n-t(h-l)=d_0+tl$. Verified. "The core Gram gives orthogonality": the retained core rows have Gram $I\otimes(nI-s_0Q_0-s_1Q_1)$, and the tails $B_0B_0\Tr=s_0I$, $B_1B_1\Tr=s_1I$ cancel it. Verified.

Verdict for the s_1/range paragraph: **PARTIAL** (D2).

## Equation (eq:gap)

$E^\perp=(\mathrm{row}\,C_8\cap\mathrm{row}\,C_{19})^\perp=\ker C_8+\ker C_{19}$. The row space of $B_1$ is $\bigoplus_i \mathrm{row}(C_{\sigma(i)})\otimes w_i$, and each summand contains $E\otimes w_i$, so the row space contains $E\otimes\R^{s_1/32}$. The rows of $B_1$ are orthogonal with squared norm $s_1$, so
$\|B_1y\|^2=s_1\|\mathrm{proj}_{\mathrm{row}}y\|^2\ge s_1\|(\Pi_E\otimes I)y\|^2=s_1\sum_{\text{cols}}\mathrm{dist}^2(\text{col},E^\perp)\ge s_1\cdot\beta s_1/32$.
Each column of the $32\times(s_1/32)$ reshaping is a $\pm1$ vector of length 32. $\beta>0$ because finitely many $\pm1$ vectors avoid the subspace (Proposition cert, outside this scope). Verdict: **PASS.**

## Lemma 5 (lem:base) (Q3)

**Opening reduction.**
- On surviving block rows, $b=-(B_0y_0)\otimes v_0-(B_1y_1)\otimes v_1\in V$. Verified from $A$'s tail structure.
- $\lceil l/K\rceil\le2\tau q+1<\eta q$, since $h=2qK$. Lemma 4 applies with $a=\lceil l/K\rceil$.
- Two core rows in a half differ in $n/2$ places, so $b_i-b_{i'}$ is twice a sum of $n/2$ signs and is $\equiv0\pmod4$. Together with $\equiv0\pmod m$, with $m$ odd, the difference is a multiple of $n$. Verified.
- $\|\Pi b\|^2=n\|\Pi x\|^2\le nth<n^2$. Verified.
- Squared deviation:
  - Two values $n$ apart with multiplicities $j$ and $L_0-j$ give $j(L_0-j)n^2/L_0$.
  - For $2\le j\le L_0-2$ this is $\ge n^2$, since $L_0\ge4$.
  - A range of $2n$ costs at least $2n^2$.
  - Two nonconstant halves cost at least $2(1-1/L_0)n^2\ge1.5n^2$.
  
  Hence $\Pi b\in\{0,\pm n\Pi e_i\}$. Surviving halves are constant because $b\in V$ there, so $i$ is dropped. Verified.
- $\Pi x=\pm\Pi S\Tr e_i$ gives $x\mp S\Tr e_i\in\ker\Pi=V$. Verified.

**Uniformity.** The text says: "All non-Paley blocks lie at outer differences in a bounded union of intervals of total length $O(q/P_*)+o(q)$ … and the columns touched by the omitted rows of $T_0,T_1$ number at most $(O(1/P_*+\tau)+o(1))h$".

What checks out:
- Non-Paley multiplicities: exceptional list $\ell=O(g)$; $2u\le2P$; $2z_j\asymp M/P^2\asymp q/P$; $b_j=O(g^4)$; plus offsets $0$ and $q$. That is $O(q/P)+o(q)$ offsets in a bounded number of consecutive lists.
- [kline, Section 6] ("Few blocks are not Paley blocks") gives at most $4n/(t-8)^2$ non-Paley blocks per block row, which is $O(1/P)$ of the $h\approx n/(4P)$ blocks. The cross-reference is correct.

**D3 (gap, minor).** The touched-column bound is derived only from non-Paley blocks. Two things are missing:
1. A Paley block $F_a\otimes U\pm F_j\otimes I_P$ with $j\in\{0,1\}$ acts on $v_j$ by $\pm4$. So $T_j$ has entries $\pm2$ in Paley block columns too, and those columns are "touched". They occupy $2(y_0+y_1)<4P^2=o(q)$ offsets, so they fit inside the $o(1)$ term, but the text does not say so.
2. The count of touched columns is a Minkowski sum: dropped outer indices $[0,\lceil l/K\rceil)$ plus the relevant offsets $\{0,q,\pm w,q\pm w\}$. That this is $O(l+K)+K\cdot(\text{total list length})=(O(\tau)+O(1/P)+o(1))h$ uses the fact that each list is one interval of consecutive exponents ([young, Section 3]: "Translate the polynomials to consecutive intervals") and that the number of lists is bounded. This is implicit.

Suggested sentence: "$T_j$ is nonzero only on blocks $D_0$, $Q_0$, $Q_1$ and Paley blocks with $I$-index $j$; these occupy a bounded number of intervals of exponents, of total length $O(q/P)+O(P^2+g^4)$, so the outer indices reached from $[0,\lceil l/K\rceil)$ number $O(l/K+1)+O(q/P)+o(q)$." Verdict: **PARTIAL** (claim true, justification incomplete).

**One exception.** The text says: "In every Paley block of row $i$ each half of that row contains both signs, so $v$ vanishes there".
- Off the exceptional position a Paley row is $\pm\chi(p-p')$, which takes both signs. If $c\pm1\in\{\pm1\}$ for both signs, then $c=0$. Verified.
- On non-Paley blocks $x\mp S\Tr e_i$ takes values in $\{0,\pm2\}$, so $|a_0\pm a_1|\le2$ and $|a_j|\le2$. Verified ("coefficients bounded by 2").
- $SS\Tr$ is block diagonal, so $SS\Tr e_i$ vanishes on retained rows. Hence $B_1y_1=-2(T_1a_1)_{\rm ret}$.
- $\|2T_1a_1\|^2=\lambda_1\|a_1\|^2$, using $T_1\Tr T_1=(\lambda_1/4)I$, which follows from $T_1T_1\Tr=(\lambda_1/4)I$ for a square matrix.
- $\|a_1\|^2\le4\cdot(O(1/P_*)+o(1))h$ and $\lambda_1\le2N_P=O(h)$.
- Against (eq:gap), $\gamma s_1^2\ge\gamma h^2$, this is a contradiction for $P_*>C/\gamma$, an absolute constant. Verdict: **PASS.**

**No exception.**
- Common parity: $s_j/2$ is even ($s_0=p_0+1\equiv0\pmod4$ and $g\mid s_1$), so the entries of $B_jy_j$ are congruent mod 4. Verified.
- Mod 2, $T_jT_j\Tr\equiv I$ and $T_j\ones\equiv\ones$ (odd row norms). So $a_j\equiv T_j\Tr(\epsilon\ones+d)=\epsilon\ones+T_j\Tr d$ with $d$ supported on dropped rows. $T_j\Tr d$ vanishes off the columns touched by dropped rows. So "constant parity off the touched columns" is verified.
- In every block exactly one of $a_0,a_1$ is odd, so one $j$ has $|a_j|=1$ on every untouched column. Verified.
- Display: "$s_j^2\ge\|B_jy_j\|^2=\lambda_j\|a_j\|^2-4\|(T_ja_j)_{\mathrm{drop}}\|^2\ge\lambda_j\|a_j\|^2-(O(1/P_*+\tau)+o(1))h^2\ge(\tfrac{13}{8}-O(1/P_*+\tau)-o(1))h^2$".
  - The first inequality is Bessel's inequality: rows orthogonal, norm $s_j$.
  - The equality is exact, because $\|2T_ja_j\|^2=\lambda_j\|a_j\|^2$ splits into retained and dropped rows, and $B_jy_j=-2(T_ja_j)_{\rm ret}$.
  - Dropped-row energy: let $\tilde a$ be $a_j$ restricted to the touched columns. Then $(T_ja_j)_{\rm drop}=(T_j\tilde a)_{\rm drop}$, so $4\|(T_ja_j)_{\rm drop}\|^2\le4\|T_j\tilde a\|^2=\lambda_j\|\tilde a\|^2\le\lambda_j\cdot\#\{\text{touched}\}$. This is correct as written.
  - Last step: $\lambda_j\ge13N_P/8\ge13h/8$ and $\|a_j\|^2\ge(1-O(\cdot))h$.
- Contradiction: $s_j/h\le1+O(1/P)$; even [kline]'s crude $s_j/h\le(35/32)/(61/64)$ gives $(s_j/h)^2<1.32<13/8$. So the contradiction holds with a margin of about $0.3$ for $\tau$ small and $P_*$ large. Verdict: **PASS.**

**D4 (documentation).** $\lambda_j\ge13N_P/8$ is quoted without citation. It is [kline, Section 5], first display. Also $T_j\Tr T_j=(\lambda_j/4)I$ is used, but the "facts" paragraph states only $T_jT_j\Tr$; the step is immediate for square $T_j$, but say so.

**Lemma 5 overall: PASS** once D3 is filled. The way Section 4 (Proposition max) uses Lemma 5 is consistent: it uses only maximality of $H$ for every $1\le l\le\tau h$, and the dichotomy $\Pi b\in\{0,\pm n\Pi e_i\}$ "as in the proof of Lemma base".

## Q4. Citations

All section-level citations in Section 2 point to the right place:
- [young, Sections 2–3] for notation.
- [young, Section 3] for the residue construction, $z$ and $H_U$.
- [kline, Sections 3–5 and 8]: primes in Section 3, widths in Section 4, $T_j,\lambda_j$ in Section 5, and $W$, $k=W^2$, $g$, $K$ in Section 8.
- [kline, Section 4] for the table and the window for $s_1$.
- [kline, Section 6] for the non-Paley energy estimate.
- [kouk, Theorem 1.3], as in [kline, Section 3].

Remaining items are D1 and D4, plus:

**D5 (documentation).** In the "facts" paragraph, "$S\Tr S=SS\Tr$, since both sides commute with the right side and $S$ is invertible" is garbled. The intended argument: $S$ commutes with $G=SS\Tr$, because the block algebra commutes with $Q_0$ and $Q_1$ ([kline, Section 5]); hence $S\Tr S=S^{-1}GS=G$.

**D6 (documentation, optional).** Several symbols are overloaded:
- $B_0,B_1$ are Young's Gram coefficients and also the tail arrays here.
- $L_0$ is the half length and $L_0'$ the non-Paley list length.
- $L=\log n$.
- $Q=16K$ alongside $Q_j$.

None causes a mathematical error, but renaming the tail arrays would avoid confusion with [young, (residue)].

## Overall verdict for Section 2: PASS

Lemma 4, eq:gap, and the B_1 deficit range are correct; the range is verified sharp by enumeration. Lemma 5's three cases are correct, including the dropped-row energy bound in the "No exception" display. Two repairs are needed:
- **D2:** the intermediate inequality "$s_1-h+l\le\Delta_P/4+\tau h$" is false by $O(\Delta_P/t)$. Fix it via $s_1-h+l\le(9/64+\tau)N_P$.
- **D3:** one sentence should account for Paley blocks with $I$-index 0 or 1 among the touched columns, and for the interval counting.

D1, D4, D5 and D6 are documentation.
