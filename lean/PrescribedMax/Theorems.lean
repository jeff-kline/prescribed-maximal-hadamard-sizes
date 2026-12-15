import PrescribedMax.Basic
import PrescribedMax.Arith
import PrescribedMax.Cert
import PrescribedMax.Kron

/-!
# Headline: Lemma 14 at length `32 N`
-/

namespace PrescribedMax

open Matrix

/-- Number of common set bits among the lowest five bits of `i` and `j`. -/
def popcnt (i j : ℕ) : ℕ := ((List.range 5).filter (fun t => i.testBit t && j.testBit t)).length

/-- The Walsh (Sylvester) matrix of order 32. -/
def W32 : Matrix (Fin 32) (Fin 32) ℤ := Matrix.of fun i j => (-1) ^ popcnt i.val j.val

theorem W32_sign : IsSignMat W32 := by
  have h : ∀ i j : Fin 32, (W32 i j : ℤ) = 1 ∨ (W32 i j : ℤ) = -1 := by
    decide +kernel
  exact h

theorem W32_orth : W32 * W32.transpose = (32 : ℤ) • (1 : Matrix (Fin 32) (Fin 32) ℤ) := by
  refine Matrix.ext ?_
  decide +kernel

theorem W32_ker (x : Fin 32 → ℚ) (hx : (W32.map (Int.cast : ℤ → ℚ)) *ᵥ x = 0) : x = 0 := by
  sorry

theorem deficits_32N (N : ℕ) (W : Matrix (Fin N) (Fin N) ℤ) (hW : IsSignMat W)
    (hWW : W * W.transpose = (N : ℤ) • (1 : Matrix (Fin N) (Fin N) ℤ)) (d : ℕ)
    (h1 : 126 ≤ d) (h2 : d + 180 ≤ 19 * N) :
    ∃ (r : ℕ) (H : Matrix (Fin r) (Fin 32 × Fin N) ℤ),
      IsSignMat H ∧ H * H.transpose = ((32 * N : ℕ) : ℤ) • (1 : Matrix (Fin r) (Fin r) ℤ) ∧
        IsMaximal H ∧ r + d = 32 * N := by
  sorry

theorem deficits_1024_instance :
    ∃ (r : ℕ) (H : Matrix (Fin r) (Fin 32 × Fin 32) ℤ),
      IsSignMat H ∧ H * H.transpose = ((32 * 32 : ℕ) : ℤ) • (1 : Matrix (Fin r) (Fin r) ℤ) ∧
        IsMaximal H ∧ r + 126 = 32 * 32 := by
  sorry

theorem deficits_1024_instance_428 :
    ∃ (r : ℕ) (H : Matrix (Fin r) (Fin 32 × Fin 32) ℤ),
      IsSignMat H ∧ H * H.transpose = ((32 * 32 : ℕ) : ℤ) • (1 : Matrix (Fin r) (Fin r) ℤ) ∧
        IsMaximal H ∧ r + 428 = 32 * 32 := by
  sorry

end PrescribedMax
