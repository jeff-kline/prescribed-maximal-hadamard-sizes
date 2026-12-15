import PrescribedMax.Basic

/-!
# S7, S8: admissible levels and squared deviations (Lemma 11)
-/

namespace PrescribedMax

open Matrix

/-- Marked positions in the sense `z ≠ 0` (`y = 2 z` on these halves). -/
def markedNZ {L : ℕ} (c : Fin L → ℚ) (ξ : ℚ) : Finset (Fin L) :=
  Finset.univ.filter (fun i => c i + ξ ≠ 0)

/-- Marked positions in the sense `|z| < b`. -/
def markedLt {L : ℕ} (c : Fin L → ℚ) (b : ℕ) (ξ : ℚ) : Finset (Fin L) :=
  Finset.univ.filter (fun i => |c i + ξ| < 2 * b)

/-- A level `ξ` is admissible: the shifted vector stays within `[-2b, 2b]` and a strict majority of
positions are unmarked. -/
def Admissible (L : ℕ) (c : Fin L → ℚ) (b : ℕ) (marked : ℚ → Finset (Fin L)) (ξ : ℚ) : Prop :=
  (∀ i, |c i + ξ| ≤ 2 * b) ∧ L < 2 * (Finset.univ \ marked ξ).card

theorem admissible_of_few (L : ℕ) (c : Fin L → ℚ) (b : ℕ) (marked : ℚ → Finset (Fin L)) (ξ : ℚ)
    (hbd : ∀ i, |c i + ξ| ≤ 2 * b) (hfew : 2 * (marked ξ).card < L) :
    Admissible L c b marked ξ := by
  sorry

theorem marked_unique_NZ (L : ℕ) (c : Fin L → ℚ) (b : ℕ) (ξ ξ' : ℚ)
    (h : Admissible L c b (markedNZ c) ξ) (h' : Admissible L c b (markedNZ c) ξ') :
    markedNZ c ξ = markedNZ c ξ' := by
  sorry

theorem marked_unique_Lt (L : ℕ) (c : Fin L → ℚ) (b : ℕ) (ξ ξ' : ℚ)
    (h : Admissible L c b (markedLt c b) ξ) (h' : Admissible L c b (markedLt c b) ξ') :
    markedLt c b ξ = markedLt c b ξ' := by
  sorry

/-- If `v` is a most frequent value of `y` and `a` entries differ from it,
the squared deviation from the mean is at least `a / 2`. -/
theorem dev_ge_half (L : ℕ) (hL : 0 < L) (y : Fin L → ℤ) (v : ℤ)
    (hv : ∀ w, (Finset.univ.filter (fun i => y i = w)).card ≤
      (Finset.univ.filter (fun i => y i = v)).card) :
    ((Finset.univ.filter (fun i => y i ≠ v)).card : ℚ) ≤
      2 * ∑ i, ((y i : ℚ) - (∑ k, (y k : ℚ)) / L) ^ 2 := by
  sorry

/-- Two adjacent values: the squared deviation is `j (L - j) / L` where `j` counts the upper value. -/
theorem dev_two_values (L : ℕ) (hL : 0 < L) (y : Fin L → ℤ) (w : ℤ)
    (hy : ∀ i, y i = w ∨ y i = w + 1) (j : ℕ)
    (hj : j = (Finset.univ.filter (fun i => y i = w + 1)).card) :
    ∑ i, ((y i : ℚ) - (∑ k, (y k : ℚ)) / L) ^ 2 = (j : ℚ) * (L - j) / L := by
  sorry

end PrescribedMax
