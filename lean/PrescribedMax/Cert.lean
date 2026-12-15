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
  intro i j
  simp only [C8, Matrix.of_apply]
  split_ifs <;> simp

theorem C19_sign : IsSignMat C19 := by
  intro i j
  simp only [C19, Matrix.of_apply]
  split_ifs <;> simp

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
theorem reach_bit : (reach weights).testBit 8141507 = false := by
  decide +kernel

/-! ### Soundness of `reach` (one direction) -/

/-- The sum of the entries of `ws` selected by `ε` (by position). -/
def selSum : List ℕ → (ℕ → Bool) → ℕ
  | [], _ => 0
  | w :: ws, ε => (if ε 0 then w else 0) + selSum ws (fun p => ε (p + 1))

theorem reach_sound : ∀ (ws : List ℕ) (ε : ℕ → Bool) (d k : ℕ), d.testBit k = true →
    (ws.foldl (fun d w => d ||| (d <<< w)) d).testBit (k + selSum ws ε) = true
  | [], ε, d, k, h => by simpa [selSum] using h
  | w :: ws, ε, d, k, h => by
    simp only [List.foldl_cons, selSum]
    by_cases hε : ε 0 = true
    · rw [if_pos hε]
      have hk : (d ||| (d <<< w)).testBit (k + w) = true := by
        simp [Nat.testBit_or, Nat.testBit_shiftLeft, h]
      have := reach_sound ws (fun p => ε (p + 1)) (d ||| (d <<< w)) (k + w) hk
      rwa [show k + (w + selSum ws fun p => ε (p + 1)) = k + w + selSum ws fun p => ε (p + 1)
        by omega]
    · rw [if_neg hε]
      have hk : (d ||| (d <<< w)).testBit k = true := by
        simp [Nat.testBit_or, h]
      have := reach_sound ws (fun p => ε (p + 1)) (d ||| (d <<< w)) k hk
      simpa using this

theorem selSum_ofFn : ∀ (n : ℕ) (f : Fin n → ℕ) (ε : ℕ → Bool),
    selSum (List.ofFn f) ε = ∑ j : Fin n, if ε j.val then f j else 0
  | 0, f, ε => by simp [selSum]
  | n + 1, f, ε => by
    rw [List.ofFn_succ, selSum, Fin.sum_univ_succ]
    first
    | exact congrArg₂ (· + ·) (by simp)
        (selSum_ofFn n (fun j => f j.succ) (fun p => ε (p + 1)))
    | (congr 1
       · simp
       · exact selSum_ofFn n (fun j => f j.succ) (fun p => ε (p + 1)))

theorem weights_eq : weights = List.ofFn (fun j : Fin 32 => (uVec j).natAbs) := by
  decide +kernel

theorem sum_natAbs : ∑ j : Fin 32, (uVec j).natAbs = 16283014 := by
  decide +kernel

theorem u_sign_ne_zero (s : Fin 32 → ℤ) (hs : IsSignVec s) : uVec ⬝ᵥ s ≠ 0 := by
  intro hzero
  -- the selector
  obtain ⟨ε, hε⟩ : ∃ ε : ℕ → Bool, ∀ j : Fin 32, ε j.val = decide (0 < uVec j * s j) :=
    ⟨fun p => if h : p < 32 then decide (0 < uVec ⟨p, h⟩ * s ⟨p, h⟩) else false,
      fun j => by simp [j.isLt]⟩
  -- termwise identity
  have hterm : ∀ j : Fin 32, uVec j * s j =
      if ε j.val = true then ((uVec j).natAbs : ℤ) else -((uVec j).natAbs : ℤ) := by
    intro j
    rw [hε j]
    rcases Int.natAbs_eq (uVec j) with h1 | h1 <;> rcases hs j with h2 | h2 <;>
      rw [h2] <;> simp only [decide_eq_true_eq] <;> split_ifs <;> omega
  have hsum : ∑ j, uVec j * s j = 0 := hzero
  have hP : ∑ j : Fin 32, ((if ε j.val = true then (uVec j).natAbs else 0 : ℕ) : ℤ) =
      ((∑ j : Fin 32, if ε j.val = true then (uVec j).natAbs else 0 : ℕ) : ℤ) :=
    (Nat.cast_sum _ _).symm
  have hid : ∀ j : Fin 32, uVec j * s j =
      2 * ((if ε j.val = true then (uVec j).natAbs else 0 : ℕ) : ℤ) - ((uVec j).natAbs : ℤ) := by
    intro j
    rw [hterm j]
    split_ifs <;> omega
  have hsum2 : ∑ j : Fin 32, uVec j * s j =
      2 * ((∑ j : Fin 32, if ε j.val = true then (uVec j).natAbs else 0 : ℕ) : ℤ)
        - ∑ j : Fin 32, ((uVec j).natAbs : ℤ) := by
    rw [Finset.sum_congr rfl (fun j _ => hid j), Finset.sum_sub_distrib, ← Finset.mul_sum, hP]
  have hT : ∑ j : Fin 32, ((uVec j).natAbs : ℤ) = 16283014 := by
    exact_mod_cast sum_natAbs
  rw [hT] at hsum2
  have hPval : (∑ j : Fin 32, if ε j.val = true then (uVec j).natAbs else 0 : ℕ) = 8141507 := by
    omega
  -- soundness of `reach`
  have hb : (List.foldl (fun d w => d ||| (d <<< w)) 1 (List.ofFn fun j : Fin 32 => (uVec j).natAbs)).testBit
      (0 + selSum (List.ofFn fun j : Fin 32 => (uVec j).natAbs) ε) = true :=
    reach_sound _ ε 1 0 (by decide)
  rw [selSum_ofFn, hPval] at hb
  have hr := reach_bit
  rw [reach, weights_eq] at hr
  simp only [zero_add] at hb
  rw [hb] at hr
  exact absurd hr (by decide)

/-- A vector annihilated by one of the arrays is orthogonal to `u`. -/
theorem dot_ker {n : ℕ} (A : Matrix (Fin n) (Fin 32) ℤ) (c : Fin n → ℤ)
    (hc : Matrix.vecMul c A = (16 : ℤ) • uVec) (z : Fin 32 → ℚ)
    (hz : (A.map (Int.cast : ℤ → ℚ)) *ᵥ z = 0) : (fun j => (uVec j : ℚ)) ⬝ᵥ z = 0 := by
  have h16 : ∀ j, (16 : ℚ) * (uVec j : ℚ) = ∑ k, (c k : ℚ) * (A k j : ℚ) := by
    intro j
    have h := congrFun hc j
    simp only [Matrix.vecMul, dotProduct, Pi.smul_apply, smul_eq_mul] at h
    have h' := congrArg (Int.cast : ℤ → ℚ) h
    push_cast at h'
    linarith
  have key : (16 : ℚ) * ((fun j => (uVec j : ℚ)) ⬝ᵥ z) = 0 := by
    simp only [dotProduct, Finset.mul_sum]
    calc ∑ j, (16 : ℚ) * ((uVec j : ℚ) * z j)
        = ∑ j, (∑ k, (c k : ℚ) * (A k j : ℚ)) * z j := by
          apply Finset.sum_congr rfl
          intro j _
          rw [← mul_assoc, h16 j]
      _ = ∑ k, (c k : ℚ) * ∑ j, (A k j : ℚ) * z j := by
          simp only [Finset.sum_mul, Finset.mul_sum]
          rw [Finset.sum_comm]
          apply Finset.sum_congr rfl
          intro k _
          apply Finset.sum_congr rfl
          intro j _
          ring
      _ = 0 := by
          apply Finset.sum_eq_zero
          intro k _
          have h := congrFun hz k
          simp only [Matrix.mulVec, dotProduct, Matrix.map_apply, Pi.zero_apply] at h
          rw [h, mul_zero]
  linarith

/-- Proposition 17. -/
theorem kernelSum_no_sign (x y : Fin 32 → ℚ)
    (hx : (C8.map (Int.cast : ℤ → ℚ)) *ᵥ x = 0) (hy : (C19.map (Int.cast : ℤ → ℚ)) *ᵥ y = 0)
    (s : Fin 32 → ℤ) (hs : IsSignVec s) : (fun j => (s j : ℚ)) ≠ x + y := by
  intro heq
  have h1 := dot_ker C8 coefA C8_cert x hx
  have h2 := dot_ker C19 coefB C19_cert y hy
  have h3 : (fun j => (uVec j : ℚ)) ⬝ᵥ (fun j => (s j : ℚ)) = 0 := by
    rw [heq, dotProduct_add, h1, h2, add_zero]
  rw [dot_cast] at h3
  exact u_sign_ne_zero s hs (by exact_mod_cast h3)

theorem C8_isMaximal : IsMaximal C8 := by
  intro x hx h0
  have h1 : (C8.map (Int.cast : ℤ → ℚ)) *ᵥ (fun j => (x j : ℚ)) = 0 := by
    rw [cast_mulVec, h0]
    funext i
    simp
  have h2 : (C19.map (Int.cast : ℤ → ℚ)) *ᵥ (0 : Fin 32 → ℚ) = 0 := Matrix.mulVec_zero _
  exact kernelSum_no_sign _ _ h1 h2 x hx (add_zero _).symm

theorem C19_isMaximal : IsMaximal C19 := by
  intro x hx h0
  have h1 : (C19.map (Int.cast : ℤ → ℚ)) *ᵥ (fun j => (x j : ℚ)) = 0 := by
    rw [cast_mulVec, h0]
    funext i
    simp
  have h2 : (C8.map (Int.cast : ℤ → ℚ)) *ᵥ (0 : Fin 32 → ℚ) = 0 := Matrix.mulVec_zero _
  exact kernelSum_no_sign _ _ h2 h1 x hx (zero_add _).symm

end PrescribedMax
