import PrescribedMax.Basic

/-!
# S1, S2: the reflection `G` and reflection of disjoint fours (Sections 3 and 4)
-/

namespace PrescribedMax

open Matrix

/-- The reflection `G = I - J/2` on four columns. -/
def G : Matrix (Fin 4) (Fin 4) ℚ := 1 - (1/2 : ℚ) • Matrix.of (fun _ _ => (1 : ℚ))

theorem G_transpose : G.transpose = G := by
  sorry

theorem G_mul_self : G * G = 1 := by
  sorry

theorem minus_even_iff (c : Fin 4 → ℤ) (hc : IsSignVec c) :
    Even (Finset.univ.filter (fun i => c i = -1)).card ↔ (4 : ℤ) ∣ ∑ i, c i := by
  sorry

theorem G_sign_even (c : Fin 4 → ℤ) (hc : IsSignVec c) (h : (4 : ℤ) ∣ ∑ i, c i) :
    ∃ c' : Fin 4 → ℤ, IsSignVec c' ∧ G *ᵥ (fun i => (c i : ℚ)) = fun i => (c' i : ℚ) := by
  sorry

theorem G_sign_odd (c : Fin 4 → ℤ) (hc : IsSignVec c) (h : ¬ (4 : ℤ) ∣ ∑ i, c i) :
    ∃ k : Fin 4, ∃ e : ℤ, (e = 2 ∨ e = -2) ∧
      G *ᵥ (fun i => (c i : ℚ)) = fun i => if i = k then (e : ℚ) else 0 := by
  sorry

section Reflect

variable {n : Type*} [Fintype n] [DecidableEq n] {ι : Type*} [Fintype ι]

/-- The matrix acting as `G` on the range of each embedding `q t` and as the identity elsewhere. -/
def reflectMat (q : ι → (Fin 4 ↪ n)) : Matrix n n ℚ :=
  1 + ∑ t : ι, ∑ a : Fin 4, ∑ b : Fin 4,
    Matrix.single (q t a) (q t b) (G a b - (if a = b then (1 : ℚ) else 0))

theorem reflectMat_transpose (q : ι → (Fin 4 ↪ n)) :
    (reflectMat q).transpose = reflectMat q := by
  sorry

theorem reflectMat_mul_self (q : ι → (Fin 4 ↪ n))
    (hq : ∀ s t, s ≠ t → Disjoint (Set.range (q s)) (Set.range (q t))) :
    reflectMat q * reflectMat q = 1 := by
  sorry

end Reflect

theorem gram_reflect {m n : Type*} [Fintype n] [DecidableEq n] (A : Matrix m n ℚ)
    (Q : Matrix n n ℚ) (hQt : Q.transpose = Q) (hQ : Q * Q = 1) :
    (A * Q) * (A * Q).transpose = A * A.transpose := by
  sorry

/-- A row orthogonal to a reflected column corresponds to an unreflected one.  This holds for
every matrix `Q`; the brief's hypotheses `Qᵀ = Q`, `Q * Q = 1` are not needed. -/
theorem orth_reflect_iff {n : Type*} [Fintype n] (Q : Matrix n n ℚ) (r c : n → ℚ) :
    (Q.transpose *ᵥ r) ⬝ᵥ c = 0 ↔ r ⬝ᵥ (Q *ᵥ c) = 0 := by
  sorry

end PrescribedMax
