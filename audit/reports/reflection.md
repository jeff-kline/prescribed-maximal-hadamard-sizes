# Examination of reflection.md, Sections 1 (two intervals), 2, 3, 4 and 5

Examiner: cold, single agent, 15 December 2026.
Materials: `audit/inputs/reflection/` (reflection.md, prime-quarter.md, young-v1.tex, two-thirds-paper.tex, check-reflection.mjs). Section 6 was not examined.

## Overall verdict: PASS, conditional on the base construction

I found no error and no unfillable gap in the examined steps. Every claim in items 1–7 checks out, by hand derivation and by independent finite tests. The verdict depends on inputs that were not supplied. They are part of the "base construction" that the brief says to treat as given:

* **B1.** H is maximal for every $1\le l\le c_0'h$ (reflection.md §1, the paragraph "Drop $l$ full groups…", line 62: "By pass 3 and Section 1 of pass 4 it is maximal"). The supplied pass 3 (prime-quarter.md, "Replacing the tail" and "Neither possibility extends") proves this only for $l=o(h)$: inequality (1) there uses "$s_1-h+l=o(s_1)$", and the one-exception case uses "$o(h)$ blocks". For $l\asymp h$, which $d\asymp n$ requires, the proof needs the "uniform projection gap" of pass 4 §1. Pass 4 was not supplied. The width-32 certificates (spectrum.md) were not supplied either.
* **B2.** A successful prime exists at the stated size. See gap G1 below. It is minor and can be repaired in two ways.

What survives if B1 fails: the whole argument, but only for $d=o(n)$, where $l=o(h)$ and the supplied pass 3 applies. That range includes the density corollary of the Statement ($d\le n^{2/3}(\log n)^{\varepsilon}$).

## Item verdicts

| Item | Verdict | Type of issue found |
|---|---|---|
| 1. Two intervals | PASS | none |
| 2. $D_0$ neighbourhoods, flip $R$ | PASS | none |
| 3. Spoiled rows, costs $4D$, $4(D+A)$, $J_*$ | PASS | documentation (D1, D3) |
| 4. Second property | PASS | documentation (D6) |
| 5. Placement | PASS | documentation (D5) |
| 6. Maximality, §4 | PASS (uses B1 in the no-exception case) | documentation (D4) |
| 7. Every $d$, §5 | PASS | gap G1 (minor), documentation (D2) |

### 1. Two intervals (reflection.md §1, "Two intervals", lines 47–60): PASS

Reconstruction. Fix a mode, $j\in\{0,1,2,3\}$. The pivot is a singleton word $f=\epsilon z^u$, split off the pivot type of the table (lines 32–38). It contributes $U_1=f-f^*$ and $U_2=z^q(f+f^*)$ with factors $H_{U_1}\otimes W_kL$ and $H_{U_2}\otimes W_kL$. On the mode these are $M_1,M_2$, so the four terms are $z^u(I\otimes M_1+z^q\otimes M_2)+z^{-u}(-I\otimes M_1+z^q\otimes M_2)$. This matches the display on line 53. Using $z^{\mathsf T}=z^{-1}$ and commutation, $S^{\mathsf T}$ contains
$$z^{-u}\bigl(I\otimes M_1^{\mathsf T}+(z^q)^{\mathsf T}\otimes M_2^{\mathsf T}\bigr)+z^{u}\bigl(-I\otimes M_1^{\mathsf T}+(z^q)^{\mathsf T}\otimes M_2^{\mathsf T}\bigr).$$
Let $I=[0,a)\cup[q,q+a)$, and let $y$ be the mode part of $\Pi b$. It is supported on $I$, and $z^{\pm q}$ maps $I$ to itself with wrap sign $-1$ on $[q,q+a)\to[0,a)$, because $z^{2q}=-I$. At the output positions $I-u$, only offsets $\delta\in u+(I-I)=u+((-a,a)\cup(q-a,q+a))$ contribute. On the mode the gap makes every such offset zero except $u$ and $q+u$, because:

* the zero list flanks $u$ with radius $\ge\eta q>a$;
* the only positive offsets that land near $u$ or $q+u$ are those near $u$;
* $\delta=0$, $\delta=q$ and the exceptional offsets $[1,\ell]$ are farther than $a$ (the gap lies inside $[\ell+1,(q-1)/2]$, so $u>\ell+\eta q$);
* the singleton's own $-u$ and $q-u$ terms land in $I+u$, which is disjoint from $I-u$ because $2u\in[2\eta q,q-2\eta q]$, a consequence of the gap lying inside $[1,(q-1)/2]$.

Undoing $z^{-u}$ on $I-u$, and $z^{u}$ on $I+u$, gives the two displayed equations (line 57) exactly, with the signs stated. Subtracting gives $2(I\otimes M_1^{\mathsf T})v=0$.

Invertibility modulo composite odd $m$: $M_1=(H^{(j\bmod 2)}_{U_1}\otimes W_k)\otimes(\text{mode multiplier})$. The first factor has Gram $KI$. On a mode, $H_U$ reduces to $H^b_U$ because $e_b$ projects onto $R=\pm1$ (young-v1.tex, the definition of $H_U$). The mode multiplier is $4U$ on the zero-sum module ($U^2=P$ there) or $4I$. Both are units modulo $m$ since $\gcd(2P,m)=1$. Modes are invariant direct summands modulo $m$ because $4P$ is a unit, and $R$ preserves each mode. The zero types 12, 03, 33, 22 annihilate modes 0, 1, 2, 3 respectively, including the $R$ factors. So "both equations are available and subtracting gives $v=0$" is correct, with no field assumption.

Hypotheses enter as follows: $\gcd(2P,m)=1$ (so $\Pi$ and the projections are defined modulo $m$); $a<\eta q\le$ gap radius; pivot offsets away from $0$ and $q/2$ (line 39, "decreasing $\eta$").

Tests (scratch `twointervals.py`, `ctl2.py`): 27 random instances over $\mathbb F_3,\mathbb F_5,\mathbb F_7$, which covers $m=15,21,105$. Other offsets were filled with arbitrary random blocks, the gap blocks were set to zero, and $M_1,M_2$ were random invertible. The restricted $S^{\mathsf T}$ was injective in every instance. A control with only the singleton terms, $M_1=I$ and $M_2=2I$ over $\mathbb F_5$ ($2^2\equiv-1$), gave rank 12 of 24 using only the $+u$ equation and rank 24 of 24 using both. This confirms line 60's remark that a single combined coefficient need not be invertible.

### 2. $D_0$ neighbourhoods and the flip (reflection.md §2, lines 68–78): PASS

From young-v1.tex eq. (array): $S=I_{2q}\otimes Z+\sum_U U\otimes H_U\otimes V_U$, with $Z=I_g\otimes T+Y\otimes W_k$, $T=C(r)D+BQ_0$, $Y=C(\theta)D+C(c_0)Q_0+C(c_1)Q_1$, and $V_U=T$ for $U\in\mathcal U_*$, $W_kQ_0$ for $z^q$, $W_kL_\nu$ otherwise.

* **$N_j$.** $S_b=I\otimes J_0\otimes W^{\otimes b}$ is supported exactly on pairs whose highest differing bit is $b$. So column $j$ of $C(r)$ is supported on $N_j$ as defined on line 70, and $|N_j|=\sum_{b\in r}2^b=r$.
* **Centre.** Middle 0 gives $T_{ij}$, which is $D$ iff $i\in N_j$; $Y_{00}=0$ because $C(\cdot)$ has zero diagonal. Middle $\mu\ne0$ gives $Y_{\mu0}W_k(i,j)$, which is $D$ iff $\mu\in\operatorname{supp}C(\theta)_{\cdot0}$, for every inner index. That is $\theta$ middles times $g$ inners.
* **Shifted offsets.** Each $a\in[1,\ell]$ lies in exactly one word. $f-f^*$ gives $\pm a$ and $z^q(f+f^*)$ gives $q\pm a$. $H_U$ has full support, and $V_U=T$ is $D$ iff $i\in N_j$. That gives $4\ell gr$ blocks.
* **$u+q$.** Only $z^q$ reaches it, with $Q_0$ blocks. So there is no $D_0$ there. No other matrix in the construction is $D_0$; $F_0\otimes(J-2I)$ has $u_0=0$.

The total is $r+g\theta+4\ell gr=Ar+g\theta=D$, as claimed.

The flip at a shifted block is $H_U(\mu,0)\in\{\pm I,\pm R\}$. It depends on the offset, through $U$, and on the middle indices, not on the inner column. The centre carries no $R$. This matches line 78.

The script `blocks.py` checks the count $D$ and the absence at $u+q$ directly, case by case.

### 3. Spoiled rows and the three costs (reflection.md §2 lines 80–82, §3 lines 86–96): PASS

* **Full reflection.** Explicit $20\times20$ blocks ($P=5$) were checked for $D_0$, all $F_i\otimes U\pm F_j\otimes I$, $F_j\otimes(J-2I)$ and $F_j\otimes J$, each with and without $R$ (scratch `tblocks.py`, 82 kinds). In every row the four entries at fixed $p'$ have even minus count, except $D_0$ at $p=p'$. So a full reflection spoils exactly $4D$ rows. The underlying reason is that every Walsh row has product $(-1)^{i\cdot\sum_\beta\beta}=1$.
* **Pair reflection.** Checked exhaustively for equal types, for the D0/Q0 mixtures and for a common flip. The parity is odd iff $p=p'$, exactly one of the two blocks is $D_0$, and $\alpha\oplus\text{flip}\in L$. At centre middles $\ne0$ both columns carry the same $Y_{\mu0}$, so those reversals cancel. This confirms "symmetric difference … at all shifted offsets and at the centre with middle 0 only".
* **$X$, $Y$, $j_*$.** By hand: $X=\{0,1\}$. If bit 1 of $r$ is 0, then $N_0\cap[0,4)=\{1\}$, $N_2\cap[0,4)=\{3\}$, $Y=\{1,3\}$ and $j_*=1$. If bit 1 is 1, the sets are $\{1,2,3\}$ and $\{0,1,3\}$, $Y=\{0,2\}$ and $j_*=0$. Indices $\ge4$ cancel. Then $j_*\oplus j_F=1\in N$ because $r$ is odd.
* **Event 2.** $N_1\setminus N_0=\{0\}$ in $1+4\ell g=A$ blocks, so the cost is $4(D+A)$. This holds when both reflections share one $p'$ (D1).
* **$J_*$ odd.** The two pair sets are cosets of the distinct subgroups $\langle1\rangle$ and $\langle2\rangle$ of $\mathbb F_2^2$, whatever the flips, so they meet in one point and their union has 3 elements. Common outer offsets are:
  * $0$, at middle 0 only: masked by $F$, since $0=-\ell+\ell$;
  * $1$, at middle 0 only: unmasked, at distance $\ell+1$;
  * $-(\ell-1),\dots,-1$ and $q-\ell+1,\dots,q-1$, with all $g$ middles: fully masked by $F$'s shifted support;
  * $2,\dots,\ell$ and $q+2,\dots,q+\ell$, with all $g$ middles: unmasked.

  $F$ masks only partially at its own centre $-\ell$, which is not a common offset. At $q$ and $q+1$ the relevant centred pair is absent. So $J_*\equiv1\pmod 2$, and $J_*=O(\ell g^2)=O(g^3)$.
* **Test of the bit-dependent choice.** I wrote `blocks.py` independently of check-reflection.mjs. It derives block types from Young's formulas, uses the actual $\ell\in[8g,32g)$ from the congruence on line 21, uses $q$ with wrap, and draws flips at random. All 16 cases at $g=8$ (odd $r<8$, $\theta=1..4$) pass, and so do $g=16$, $r\in\{3,15\}$, $\theta\in\{1,4\}$. For example $g=8$, $r=3$, $\theta=1$ gives $\ell=219$, $D=21035$, $A=7009$, $J_*=115723$ (odd). The checks were cost $4D$, cost $4(D+A)$, $J_*$ odd and every subset count $\ge4g$.
* **Control (`ctl.py`).** Fixing $j_F=0$ makes $J_*$ even for $r=3$ and $r=7$ (bit 1 set). Fixing $j_F=1$ fails for $r=1$ and $r=5$. This reproduces the note's report that a fixed choice failed for $r=3$, and confirms that the bit-1 rule is necessary.
* **check-reflection.mjs** runs: "336 local layouts passed…" in 4.1 s. Its layout model uses $\ell\in\{1,3,5\}$, not the real range, treats the antipode by a flag, and uses one deterministic flip pattern. My test removes those three simplifications.

### 4. Second property (reflection.md §3, line 98): PASS

* Event 1, or any single full reflection: $4D\ge4g$.
* Both full reflections of event 2: $4|L_0\triangle L_1|=8A$.
* Event 3:
  * if $F$ is selected, offset $-2\ell$ is reached by $F$ alone and gives $4gr$ rows;
  * otherwise, if $P_1$ is selected, offset $\ell+1$ is reached by $P_1$ alone and gives $2\cdot g\cdot|Y|=4g$ rows ($|Y|=2$);
  * otherwise $P_0$ alone gives $4g$ rows at any shifted offset.

These offsets are checked against wrap. All 7 and 3 subsets were also counted in `blocks.py`. Rows from different events are disjoint because they have different $p$, so the counts add.

### 5. Placement (reflection.md §3, line 100): PASS

With $\tau=\lceil l/K\rceil+2\ell+1$, the spoiled outer indices modulo $q$ lie in $[\lceil l/K\rceil+1,\lceil l/K\rceil+3\ell+2]$; this is checked in `blocks.py` with $\lceil l/K\rceil=3$. They therefore miss the dropped outer range $[0,\lceil l/K\rceil)$, and together with it they fit $[0,a)\cup[q,q+a)$ with $a=\lceil l/K\rceil+3\ell+4\le 2c_0'q+O(g)<\eta q$ once $2c_0'<\eta$ (D5). Events reuse the same block columns at distinct $p'$, so their column sets are disjoint and their spoiled rows are disjoint. With $s=o(P)$ events, a reference coordinate stays unused and each half keeps $\ge2P-2s$ rows.

### 6. Maximality after the reflections (reflection.md §4, lines 104–130): PASS

* **Pullback.** The pullback is $\hat G c$; its core $x$ is integral with $\|x\|^2=th$, and $b=Sx$ is constant on surviving halves because their tails agree. The tail form $B_0(\rho)y_0+f_1(\alpha)B_1(\rho)y_1$ is constant on a half. All rows outside $I$ survive, so §1 applies. Then $\|\Pi b\|^2=n\|\Pi x\|^2\le nth<n^2$.
* **Mod-four congruence.**
  * Two core rows in the same half differ in exactly $n/2$ places: from $SS^{\mathsf T}$, $\langle S_i,S_j\rangle=-(s_0+s_1)=th-n$. This holds in dropped groups too.
  * $n/2$ is even, so a sign input gives a difference $\equiv0\pmod 4$.
  * On an active four, $\langle d,x|_F\rangle\equiv0$ and $\langle d,\tilde x|_F\rangle\equiv2\#\mathrm{dis}\pmod 4$.
  * The reference row at an unused $p_0$ is even on every reflected four (§2), so $\#\mathrm{dis}\equiv$ the parity of row $i$.

  The congruence on lines 112–115 is therefore correct. `cong.py` checked it in 20000 random trials.
* **Variance.** An odd row minus an even row is $\equiv2\pmod4$ and $\equiv0\pmod m$, so its absolute value is $\ge2m=n/2$. A half with $a'\le2s$ odd rows has deviation sum $\ge a'(L-a')n^2/(4L)\ge(1-s/P)a'n^2/4$. The second property gives total $\ge(1-s/P)g>1$, a contradiction. So $x$ is a sign vector.
* **Single exception.** Differences are now divisible by $4m=n$. Range $\ge2$ costs $\ge2$, a split $(j,L-j)$ costs $j(L-j)/L\ge1$ unless $j\in\{1,L-1\}$ (with $L\ge4$), and two nonconstant halves cost $\ge3/2$. So $\Pi b\in\{0,\pm n\Pi e_i\}$. This step is correct.
* **No exception in a surviving group.** Constancy extends the row equations to the spoiled rows, so the pullback is orthogonal to all of $H$, which contradicts B1.
* **Exception $i$ in a surviving group.** $i$ cannot be retained, since some other retained row shares its value. So $i$ is spoiled.
* **Residual step.** $\Pi x=S^{\mathsf T}\Pi e_i=u_i$ after a sign change. $\langle u_i,u_j\rangle=ne_i^{\mathsf T}\Pi e_j=-n/L$ and $\|u\|^2=n(1-1/L)$. The residuals have norm$^2$ $n/L$, and their inner products with $r_j$ equal $n/L$. Equality in Cauchy–Schwarz then forces $r_w=r_j=r_{H_i}$, so the pullback equals $H_i$, whose image is not a sign row. The argument is correct.

### 7. Hitting every $d$ (reflection.md §5, lines 134–136): PASS

* $R\in[4P,8P)$ and $l=(d-d_0-R)/4P\ge1$ need $d\ge d_0+12P$. This holds because $d_0\asymp n^{2/3}g^2=o(n^{2/3}L^\varepsilon)$ and $P=o(n^{2/3})$. Also $l\le cn/4P\le c_0'h$ for $c<c_0'$.
* $J_*$ is odd, so $z\in\{0,..,3\}$ exists, and $T=(R-zJ_*)/4\in[P-O(g^3),2P)$.
* $\gcd(D,D+A)=\gcd(D,A)=\gcd(\theta,A)=1$, using $\theta\in\{1,..,4\}$, $A$ odd and $A\equiv1\pmod 3$. So $y<D$ exists, and $x\ge0$ because $D(D+A)=O(g^6)=o(P)$.
* The total cost is exactly $4T+zJ_*=R$, so the deficit is $d_0+4Pl+R=d$.
* $x+y+z\le T/D+D+3=o(P)$.

`sec5.py` checked 60000 random $R$ with the real $(D,A,J_*)$ triples.

**Joint feasibility.** The parameters fit together: $g\to\infty$ with $g=L^{o(1)}$; $\ell<32g$; $D,A,J_*=O(g^3)$; $P$ as chosen; $q\asymp n/(8PK)\to\infty$; $a<\eta q$; $s=o(P)$; $(1-s/P)g>1$.

## Gap, documentation issues and missing hypotheses

* **G1 (gap, minor, can be filled).** reflection.md §1, line 17: "$P\asymp n^{1/3}/g^2$ a successful prime … the dyadic supply there". Pass 3 proves supply only for $n^{1/3}L^{-3\varepsilon/4}\le P\le n^{1/3}L^{-\varepsilon/4}$ (prime-quarter.md, "Counting", display), and $n^{1/3}/g^2$ lies above that range. Either repair works:
  * Extend the count: I checked the conditions at $Y\asymp n^{1/3}/g^2$. They give $H\asymp n^{1/3}g^4\gg X^{1/2}\asymp n^{1/3}g$ and $Q^2=256g^4\le H/X^{1/6}$; the margins $P^3/M=O(g^{-4})$ and $tg^3/\Delta=O(g^{-3})$ hold as the note says.
  * Use pass 3's range itself. Every use in §§1–5 still holds: $d_0\le n^{2/3}L^{3\varepsilon/4}=o(d)$, $D(D+A)=o(P)$ and $s=o(P)$.

  Neither repair is written in the note.
* **D1.** §3 item 2 (line 93) does not say that the two full reflections of event 2 share one spatial coordinate. Both the cost $4(D+A)$ and the $8A$ count in the second property require it. Event 3 does say so explicitly.
* **D2.** §5: "$x+y+z=O(P/D+1)$" omits $y<D$. The correct bound is $O(P/D+D)$, which is still $o(P)$.
* **D3.** §3 line 96: the masking sentence is correct but terse. $F$ masks partially only at its own centre $-\ell$, and $-\ell$ is not a common offset of the two pairs. Listing the common offsets, as in item 3 above, would make the argument checkable at a glance.
* **D4.** §4 line 104, "unreflected surviving rows": this means the surviving rows of $H$ before the map. The reference row need not be retained.
* **D5.** The constants should be stated: $2c_0'<\eta$ (up to $o(1)$) and $c<c_0'$. Pass 4 §1 may impose further conditions on $c_0'$ (B1).
* **D6.** Line 98, "$|Y|\ge2$": in fact $|Y|=2$ exactly.
* **Missing hypotheses.** None in the examined steps beyond B1 and B2. The choice $\theta\ne0$ is essential: $\theta=0$ would give $\gcd(D,A)=A$. The note handles it correctly but never says why.

## Reproduction

Scratch scripts are in `<scratch>/reflection/`:

* `blocks.py`, `run16.py` (`16 cases passed for g = 8`; the $g=16$ cases also pass);
* `ctl.py` (fixed-$j_F$ control);
* `twointervals.py`, `ctl2.py`;
* `tblocks.py`;
* `cong.py`;
* `sec5.py`.

Each runs single-process in under 40 s with `<venv>/bin/python`. These tests check the local finite ingredients at several sizes. They do not construct a complete array and do not certify the asymptotic proof; the hand derivations above do the proving.
