import PrescribedMax.CertData

/-!
# S9: the certificate for Proposition 17
Data (`mask8`, `mask19`, `uVec`, `coefA`, `coefB`, `weights`) is generated in `CertData.lean`
from `code/data/seed-pair-8-19.json` (sha256 2e19e1d436f8d2b3b2d00bae49f10792a337672d27be5dd3fc721e68181a9ec2).
-/

namespace PrescribedMax

open Matrix

/-- The 24 by 32 array: entry `-1` where bit `j` of the row mask is set. -/
def C8 : Matrix (Fin 24) (Fin 32) ℤ :=
  Matrix.of fun i j => if Nat.testBit (mask8 i) j.val then -1 else 1

/-- The 13 by 32 array. -/
def C19 : Matrix (Fin 13) (Fin 32) ℤ :=
  Matrix.of fun i j => if Nat.testBit (mask19 i) j.val then -1 else 1

theorem C8_orth : C8 * C8.transpose = (32 : ℤ) • (1 : Matrix (Fin 24) (Fin 24) ℤ) := by
  refine Matrix.ext ?_
  decide +kernel

theorem C19_orth : C19 * C19.transpose = (32 : ℤ) • (1 : Matrix (Fin 13) (Fin 13) ℤ) := by
  refine Matrix.ext ?_
  decide +kernel

theorem C8_sign : IsSignMat C8 := by
  sorry

theorem C19_sign : IsSignMat C19 := by
  sorry

theorem C8_cert : Matrix.vecMul coefA C8 = (16 : ℤ) • uVec := by
  funext j
  revert j
  decide +kernel

theorem C19_cert : Matrix.vecMul coefB C19 = (16 : ℤ) • uVec := by
  funext j
  revert j
  decide +kernel

/-- The reachable-sums bitset: bit `t` is set iff some sub-multiset of `ws` sums to `t`. -/
def reach (ws : List ℕ) : ℕ := ws.foldl (fun d w => d ||| (d <<< w)) 1

/-- The kernel check (the probe): no subset of `|u_j|` sums to 8141507. -/
set_option profiler true in
theorem reach_bit : (reach weights).testBit 8141507 = false := by
  decide +kernel

theorem u_sign_ne_zero (s : Fin 32 → ℤ) (hs : IsSignVec s) : uVec ⬝ᵥ s ≠ 0 := by
  sorry

/-- Proposition 17. -/
theorem kernelSum_no_sign (x y : Fin 32 → ℚ)
    (hx : (C8.map (Int.cast : ℤ → ℚ)) *ᵥ x = 0) (hy : (C19.map (Int.cast : ℤ → ℚ)) *ᵥ y = 0)
    (s : Fin 32 → ℤ) (hs : IsSignVec s) : (fun j => (s j : ℚ)) ≠ x + y := by
  sorry

theorem C8_isMaximal : IsMaximal C8 := by
  sorry

theorem C19_isMaximal : IsMaximal C19 := by
  sorry

end PrescribedMax
