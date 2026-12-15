import PrescribedMax.Basic

/-!
# S10: the combined array (Lemma 14, general form)
-/

namespace PrescribedMax

open Matrix

variable {m N : ℕ} {r : Fin N → ℕ}

/-- Rows `(i, k)`, columns `(α, β)`: entry `C i k α * W i β`. -/
def combine (W : Matrix (Fin N) (Fin N) ℤ) (C : (i : Fin N) → Matrix (Fin (r i)) (Fin m) ℤ) :
    Matrix (Σ i, Fin (r i)) (Fin m × Fin N) ℤ :=
  Matrix.of fun ik αβ => C ik.1 ik.2 αβ.1 * W ik.1 αβ.2

/-- Kernel obstruction: the kernels of the `C i` sum to a space with no sign vector. -/
def KernelObstruction (C : (i : Fin N) → Matrix (Fin (r i)) (Fin m) ℤ) : Prop :=
  ∀ z : Fin N → Fin m → ℚ, (∀ i, ((C i).map (Int.cast : ℤ → ℚ)) *ᵥ z i = 0) →
    ∀ s : Fin m → ℤ, IsSignVec s → (fun j => (s j : ℚ)) ≠ ∑ i, z i

theorem obstruction_of_separating (C : (i : Fin N) → Matrix (Fin (r i)) (Fin m) ℤ)
    (u : Fin m → ℚ)
    (hu : ∀ i (z : Fin m → ℚ), ((C i).map (Int.cast : ℤ → ℚ)) *ᵥ z = 0 → u ⬝ᵥ z = 0)
    (hsep : ∀ s : Fin m → ℤ, IsSignVec s → u ⬝ᵥ (fun j => (s j : ℚ)) ≠ 0) :
    KernelObstruction C := by
  sorry

theorem combine_sign (W : Matrix (Fin N) (Fin N) ℤ) (C : (i : Fin N) → Matrix (Fin (r i)) (Fin m) ℤ)
    (hW : IsSignMat W) (hC : ∀ i, IsSignMat (C i)) : IsSignMat (combine W C) := by
  sorry

theorem combine_orth (W : Matrix (Fin N) (Fin N) ℤ) (C : (i : Fin N) → Matrix (Fin (r i)) (Fin m) ℤ)
    (hWW : W * W.transpose = (N : ℤ) • (1 : Matrix (Fin N) (Fin N) ℤ))
    (hC : ∀ i, C i * (C i).transpose = (m : ℤ) • (1 : Matrix (Fin (r i)) (Fin (r i)) ℤ)) :
    combine W C * (combine W C).transpose =
      ((m * N : ℕ) : ℤ) • (1 : Matrix (Σ i, Fin (r i)) (Σ i, Fin (r i)) ℤ) := by
  sorry

theorem combine_isMaximal (W : Matrix (Fin N) (Fin N) ℤ)
    (C : (i : Fin N) → Matrix (Fin (r i)) (Fin m) ℤ)
    (hWW : W * W.transpose = (N : ℤ) • (1 : Matrix (Fin N) (Fin N) ℤ))
    (hN : 0 < N) (hobs : KernelObstruction C) : IsMaximal (combine W C) := by
  sorry

theorem combine_rows : Fintype.card (Σ i, Fin (r i)) = ∑ i, r i := by
  sorry

end PrescribedMax
