# Lemma lem:bounded, final paragraph ("For the marked sets, fix $e$.") — process-separated check

Scope: paper/main.tex, Lemma `lem:bounded` (lines 284–298), last paragraph, checked against
Section 2 (halves, V, Pi, S^T preserving V), Section 3 (reflections; the five block columns in "Placement"),
Section 4 (H', \hat G, x = core of \hat G z). Checked by hand. A small brute-force check of the
"same marked set for every admissible constant" step on random halves (both meanings of "marked",
b = 2,3,4, half lengths 6 and 10, 48000 trials, venv interpreter, script in the session scratchpad) found no counterexample.

**Verdict: PASS.** No error and no gap. Four documentation items follow.

## Answers

1. **Core of z off the reflected block columns.** True. \hat G acts only on the reflected fours, and by
   "Placement" every reflection of every arrangement lies in the same five block columns. Off those
   columns, core(z) = core(\hat G z) = x = y/2. Since |z| <= b, this gives |y| = 2|z| <= 2b. On the ten
   halves of the five columns, (eq:shape) with e fixed means that one recorded value of y (in [-4b,4b])
   fixes the constant v, hence y, x, and z = \hat G x on the reflected fours. Correct.

2. **Marked means z nonzero.** Correct. Put c = (1/4) S^T e, which is known once e is fixed, so y = c + v on the half.
   If fewer than P of the 2P positions are marked, then more than P positions have c_k = -v. So -v is the
   strict-majority value of c on the half, and that value is unique.

3. **Marked means |z| < b.** Correct and complete. Call a constant v *admissible* if c + v lies in [-2b,2b] on the
   whole half and |c + v| = 2b at more than P positions. The true v is admissible. Two strict majorities
   meet, and at a common position c_k + v = ±2b and c_k + v' = ∓2b, so v - v' = ±4b. Both versions lie
   in [-2b,2b] only if they are the constants ∓2b and ±2b. Each version then has an empty marked set, so
   every admissible choice gives the same marked set. There are at most two admissible constants, since
   three would need pairwise differences 4b, 4b and 8b.

4. **Final count.** Correct. A half with at least P marked positions uses up P of the u marks, so at most
   floor(u/P) halves are undetermined. For each of them, record its location (at most 2h <= w choices) and one
   value of y (in [-2b,2b], so O_b(1) choices). Add O_b(1) for the ten reflected halves and w^{O_b(1)} for e
   (previous paragraph). The total is w^{O_b(1)} * (O_b(1) w)^{u/P} = exp(C_b(1+u/P) log w).

## Documentation items (none affects correctness)

- D1 (documentation). The word "admissible" in "two admissible constants $v$" is never defined. The
  definition in item 3 above should be stated, including the condition "entries of y in [-2b,2b] on the
  whole half". Without that condition, the sentence "the two versions ... can both lie in [-2b,2b]" lacks its premise.
- D2 (documentation; this answers the question "anything left unstated?"). The strict-majority argument, in both meanings of "marked",
  applies only to halves off the five reflected block columns. The text says this through "Elsewhere ..." and
  "Off the reflected block columns ...". The sentence "On a half with fewer than $P$ marked positions ..."
  does not repeat the restriction. Inside those columns, |y| <= 2b fails on reflected fours, where
  |y| can reach 4b, so the restriction matters. The proof already covers those halves by recording them.
  Suggest: "On a half outside these block columns with fewer than $P$ marked positions ...".
- D3 (documentation). "the marked set is determined except on at most $u/P$ halves, whose locations and one
  value each we record" stops before the arithmetic. It leaves implicit the location cost (at most w per half),
  the factor w^{O_b(1)} for e from the previous paragraph, and the O_b(1) for the ten reflected halves.
  One sentence with the arithmetic would close the step.
- D4 (documentation, minor). The text calls the per-half value "the constant $v$", while v in
  (eq:shape) is a vector in V. Writing "the value of $v$ on the half" would avoid the clash.
