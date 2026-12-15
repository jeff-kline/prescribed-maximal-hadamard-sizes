import PrescribedMax.Basic

/-!
# S5, S6: the Frobenius step for `(8, 19)` and hitting the residue (Lemma 14, Prop 10)
-/

namespace PrescribedMax

theorem frob_8_19 (N d : ℕ) (h1 : 126 ≤ d) (h2 : d + 180 ≤ 19 * N) :
    ∃ a b : ℕ, 8 * a + 19 * b = d ∧ a + b ≤ N := by
  sorry

theorem frob_8_19' (e : ℕ) (h : 126 ≤ e) :
    ∃ a b : ℕ, 8 * a + 19 * b = e ∧ 8 * (a + b) ≤ e := by
  sorry

theorem hit_residue (μ ω J R : ℕ) (hμ : 0 < μ) (hcop : Nat.Coprime μ ω) (hJ : Odd J)
    (hR : 3 * J + 4 * μ * (μ + ω) ≤ R) :
    ∃ x y z : ℕ, z < 4 ∧ 4 * μ * x + 4 * (μ + ω) * y + J * z = R ∧
      4 * μ * (x + y + z) ≤ R + 4 * μ * (μ + 3) := by
  sorry

end PrescribedMax
