# Round 3 report

Added to `Reflect.lean` and the audit file: `reflect_keep`, `reflect_keep_card`, helper `map_cast_gram_rect`. No existing statement changed.

CI (2 of 3 used): 49652034599 failure 1m57s (one rewrite error in the row identity); 49652483969 success 2m16s, strict, no placeholders. Axioms for both new theorems: [propext, Classical.choice, Quot.sound].

Choices: rows of B are stated as `(B i j : ℚ) = (A.map Int.cast * reflectMat q) i j`. Added `[DecidableEq m]` (needed for `1 : Matrix m m`). `reflect_keep_card` states `card m ≤ card n ∧ card keep = keep.card ∧ card n - keep.card = (card n - card m) + (card m - keep.card)`; it needs `0 < card n` (false for empty n with nonempty m, where hAA holds trivially). The bound is proved by injectivity of `Aᵀ` over ℚ and finrank.
