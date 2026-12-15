# Recheck of Lemma `lem:bounded`, final paragraph ("For the marked sets, fix $e$, so that")

Scope: paper/main.tex, Lemma `lem:bounded` (Section 6.1), last paragraph of its proof, against
the definitions of halves and V (Section 2), reflections and placement (Section 3), and H' (Section 4).
The earlier parts of the proof (the range bound giving e, the count of z) were not rechecked.

**Verdict: PASS.** There are no errors and no gaps. Three items are labelled documentation (D1 to D3),
and D3 is minor.

## Checks

1. **Shape (item 1). Verified.** The paper takes e with $Sy-me$ constant on every half, so $Sy-me\in V$.
   $S^\top$ preserves $V$, and $S^\top S-wI=-I_h\otimes(s_0Q_0+s_1Q_1)$ maps into $V$. Hence
   $wy-mS^\top e\in V$, and dividing by $w=4m$ gives $y=c+v$ with $c=\tfrac14S^\top e$ and $v\in V$.
   $V$ is exactly the set of core vectors that are constant on each half, so $v$ has one value per half,
   and the paper calls that value the "shift". Once e is fixed, c is known.

2. **Halves outside the five block columns (item 2). Verified.** Section 3 ("Placement") says that all
   arrangements use the same five block columns, and that every reflection (full or pair) is applied
   within them. $\hat G$ is the identity elsewhere, so there $x=z$, $y=2z$ and $|y|=2|z|\le2b$. The five
   block columns contain ten halves (two per block column). One value of $y\in[-4b,4b]$ on each of these
   halves fixes $v$ there, hence $y$, hence $x$. Then $z=\hat Gx$ on reflected fours and $z=x$ elsewhere.

3. **Admissibility (item 3). Verified.** The definition reads: "$c+s$ lies in $[-2b,2b]$ at every
   position of the half and a strict majority of its positions are unmarked when $y=c+s$." Here "marked"
   means $y\ne0$ or $|y|<2b$, which is equivalent to $z\ne0$ or $|z|<b$ because $y=2z$. The true shift
   satisfies the range condition by item 2. A half has $2P$ positions, so fewer than $P$ marked positions
   means more than $P$ unmarked ones, which is a strict majority.

4. **Uniqueness of the marked set (item 4). Verified for both meanings.**
   - Marked means $z\ne0$. A strict majority of positions have $c+s=0$, so $-s$ is the strict-majority
     value of $c$ on the half. Hence $s$ is unique.
   - Marked means $|z|<b$. Take two admissible shifts $s\ne s'$. Their unmarked sets are strict majorities
     of the same half, so they meet in a position. There $c+s$ and $c+s'$ are both $\pm2b$, so
     $s'-s=\pm4b$. Both $c+s$ and $c+s'$ must lie in $[-2b,2b]$, which forces $c+s\equiv\mp2b$ and
     $c+s'\equiv\pm2b$, both constant. Then every position is unmarked under both shifts, so the marked
     set is empty either way.

   The argument compares shifts in pairs, so it covers any number of admissible shifts. The decoder does
   not need to know which halves are good: the exceptional halves are recorded, and on every other half
   some admissible shift exists (the true one) and any admissible shift gives the correct set.

5. **Count (item 5). Verified.** Halves are disjoint. Each exceptional half has at least $P$ marked
   positions and the total is at most $u$, so there are at most $\lfloor u/P\rfloor$ exceptional halves.
   - Recording cost: each exceptional half needs its location (at most $w$ halves) and one value of $y$
     ($O_b(1)$ choices), which gives $O_b(w)$ per half.
   - Total: $w^{O_b(1)}$ choices of e, times $O_b(1)^{10}$ for the reflected halves, times
     $O_b(w)^{u/P}$. This is at most $\exp(C_b(1+u/P)\log w)$ for $w\ge2$, as the lemma states.

6. **Notation (item 6).** See D2 and D3. Neither creates a mathematical ambiguity.

## Findings

- **D1 (documentation).** The lemma statement says "the number of possible marked sets". Both the proof
  and the use in Prop. `prop:mix` ("a core marked set of size $u\ge s/b$") mean marked sets of the
  **core** only. If tail positions counted, the bound would fail: the tails have length $O(w/P)$. Suggest
  "the number of possible core marked sets".

- **D2 (documentation).** The word "shift" already has other meanings in the paper:
  - "Let $z$ be Young's signed cyclic shift" in Lemma `lem:two`, which also says "Undoing the shift";
  - "still $o(k)$ shifts" in Section 2;
  - "shifted offsets" in Lemma `lem:nbhd`, Lemma `lem:odd` and Lemma `lem:subset`.

  Here, the "shift" is a constant per half, and the letter $z$ now names the kernel vector rather than
  the cyclic shift. The definition is local and emphasised, so a careful reader will not misread it. A
  different word ("offset" is also taken; perhaps "level" or "half constant") would remove the overlap.

- **D3 (documentation, minor).** Several letters in the lemma are reused with other meanings:
  - $s$ (shift) is also $s_0,s_1$, the number of arrangements $s$ in Sections 3 and 4, and the
    departure count $s$ in Prop. `prop:mix`, which applies this lemma with "$u\ge s/b$";
  - $u$ is also the outer offset in Lemma `lem:two` and Lemma `lem:nbhd`, and the vectors $u_k$ in
    Prop. `prop:max`;
  - $c$ is also the row $c$ in Prop. `prop:max` and Young's masks $c,c_0,c_1$;
  - $b$ is also $b=Sx$ in Sections 2 and 4.

  Each meaning is local and unambiguous in context, so this is optional cleanup.

- **D4 (documentation, optional).** The factor $O_b(w)^{u/P}$ silently includes the choice of how many
  exceptional halves there are, which is at most $1+u/P$. That factor is absorbed by the stated bound.
