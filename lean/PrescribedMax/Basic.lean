import Mathlib

/-!
# Definitions for the prescribed-maximal-sizes formalization
-/

namespace PrescribedMax

open Matrix

/-- Every entry of `x` is `1` or `-1`. -/
def IsSignVec {ι : Type*} (x : ι → ℤ) : Prop := ∀ i, x i = 1 ∨ x i = -1

/-- Every entry of `A` is `1` or `-1`. -/
def IsSignMat {m n : Type*} (A : Matrix m n ℤ) : Prop := ∀ i j, A i j = 1 ∨ A i j = -1

/-- `A` is maximal: no sign vector is orthogonal to every row of `A`. -/
def IsMaximal {m n : Type*} [Fintype n] (A : Matrix m n ℤ) : Prop :=
  ∀ x : n → ℤ, IsSignVec x → A *ᵥ x ≠ 0

/-- A sign vector has squared norm equal to its length. -/
lemma dot_self_sign {ι : Type*} [Fintype ι] {v : ι → ℤ} (hv : IsSignVec v) :
    v ⬝ᵥ v = (Fintype.card ι : ℤ) := by
  have h : ∀ i, v i * v i = 1 := by
    intro i
    rcases hv i with h | h <;> rw [h] <;> norm_num
  simp only [dotProduct, h]
  simp

/-- Casting a matrix-vector product from `ℤ` to `ℚ`. -/
theorem cast_mulVec {m n : Type*} [Fintype n] (A : Matrix m n ℤ) (x : n → ℤ) :
    (A.map (Int.cast : ℤ → ℚ)) *ᵥ (fun j => (x j : ℚ)) = fun i => (((A *ᵥ x) i : ℤ) : ℚ) := by
  funext i
  simp [Matrix.mulVec, dotProduct, Matrix.map_apply]

/-- Casting a dot product from `ℤ` to `ℚ`. -/
theorem dot_cast {n : Type*} [Fintype n] (u s : n → ℤ) :
    (fun j => (u j : ℚ)) ⬝ᵥ (fun j => (s j : ℚ)) = ((u ⬝ᵥ s : ℤ) : ℚ) := by
  simp [dotProduct]

/-- A Gram identity over `ℤ` transfers to `ℚ`. -/
theorem map_cast_gram {n : Type*} [Fintype n] [DecidableEq n] (W : Matrix n n ℤ) (c : ℤ)
    (h : W * W.transpose = c • (1 : Matrix n n ℤ)) :
    (W.map (Int.cast : ℤ → ℚ)) * (W.map (Int.cast : ℤ → ℚ)).transpose
      = (c : ℚ) • (1 : Matrix n n ℚ) := by
  ext i j
  have h' := congrArg (Int.cast : ℤ → ℚ) (congrFun (congrFun h i) j)
  simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.map_apply, Matrix.smul_apply,
    Matrix.one_apply, smul_eq_mul] at h' ⊢
  by_cases hij : i = j
  · subst hij
    simpa using h'
  · simpa [hij] using h'

end PrescribedMax
