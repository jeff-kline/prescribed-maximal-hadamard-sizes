import PrescribedMax.Basic
import PrescribedMax.Arith
import PrescribedMax.Cert
import PrescribedMax.Kron
import PrescribedMax.CertData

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
  intro i j
  exact neg_one_pow_eq_or ℤ (popcnt i.val j.val)

theorem W32_orth : W32 * W32.transpose = (32 : ℤ) • (1 : Matrix (Fin 32) (Fin 32) ℤ) := by
  refine Matrix.ext ?_
  decide +kernel

theorem popcnt_comm (i j : ℕ) : popcnt i j = popcnt j i := by
  unfold popcnt
  congr 1
  apply List.filter_congr
  intro t _
  rw [Bool.and_comm]

theorem W32_transpose : W32.transpose = W32 := by
  ext i j
  simp only [Matrix.transpose_apply, W32, Matrix.of_apply]
  rw [popcnt_comm]

theorem W32_ker (x : Fin 32 → ℚ) (hx : (W32.map (Int.cast : ℤ → ℚ)) *ᵥ x = 0) : x = 0 := by
  have hg := map_cast_gram W32 32 W32_orth
  rw [← Matrix.transpose_map, W32_transpose] at hg
  have h1 : ((W32.map (Int.cast : ℤ → ℚ)) * (W32.map (Int.cast : ℤ → ℚ))) *ᵥ x = 0 := by
    rw [← Matrix.mulVec_mulVec, hx, Matrix.mulVec_zero]
  have h2 : ((W32.map (Int.cast : ℤ → ℚ)) * (W32.map (Int.cast : ℤ → ℚ))) *ᵥ x = (32 : ℚ) • x := by
    have : (W32.map (Int.cast : ℤ → ℚ)) * (W32.map (Int.cast : ℤ → ℚ)) =
        (32 : ℚ) • (1 : Matrix (Fin 32) (Fin 32) ℚ) := by simpa using hg
    rw [this, Matrix.smul_mulVec, Matrix.one_mulVec]
  rw [h1] at h2
  funext i
  have := congrFun h2 i
  simp only [Pi.zero_apply, Pi.smul_apply, smul_eq_mul] at this
  simp only [Pi.zero_apply]
  linarith

/-! ### Block arrays -/

/-- Number of rows of block `i`. -/
def blockRows (a b i : ℕ) : ℕ := if i < a then 24 else if i < a + b then 13 else 32

/-- The block array for index `i`. -/
def blockArr (a b i : ℕ) : Matrix (Fin (blockRows a b i)) (Fin 32) ℤ :=
  Matrix.of fun p q =>
    if _ : i < a then (if h' : p.val < 24 then C8 ⟨p.val, h'⟩ q else 0)
    else if _ : i < a + b then (if h' : p.val < 13 then C19 ⟨p.val, h'⟩ q else 0)
    else (if h' : p.val < 32 then W32 ⟨p.val, h'⟩ q else 0)

theorem sum_blockRows (a b : ℕ) : ∀ n : ℕ,
    ∑ i ∈ Finset.range n, blockRows a b i =
      24 * min n a + 13 * (min n (a + b) - min n a) + 32 * (n - min n (a + b)) := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, ih]
    unfold blockRows
    split_ifs <;> omega

/-- Rows of `A` and `B` agree entrywise after matching row indices by value. -/
def RowEq {r r' : ℕ} (A : Matrix (Fin r) (Fin 32) ℤ) (B : Matrix (Fin r') (Fin 32) ℤ) : Prop :=
  (∀ p : Fin r, p.val < r') ∧ (∀ k : Fin r', k.val < r) ∧
    ∀ (p : Fin r) (k : Fin r'), p.val = k.val → ∀ q, A p q = B k q

theorem RowEq.sign {r r' : ℕ} {A : Matrix (Fin r) (Fin 32) ℤ} {B : Matrix (Fin r') (Fin 32) ℤ}
    (h : RowEq A B) (hB : IsSignMat B) : IsSignMat A := by
  intro p q
  obtain ⟨hr, _, hAB⟩ := h
  rw [hAB p ⟨p.val, hr p⟩ rfl q]
  exact hB _ q

theorem RowEq.gram {r r' : ℕ} {A : Matrix (Fin r) (Fin 32) ℤ} {B : Matrix (Fin r') (Fin 32) ℤ}
    (h : RowEq A B) (c : ℤ) (hB : B * B.transpose = c • (1 : Matrix (Fin r') (Fin r') ℤ)) :
    A * A.transpose = c • (1 : Matrix (Fin r) (Fin r) ℤ) := by
  obtain ⟨hr, _, hAB⟩ := h
  ext p p'
  have hB' := congrFun (congrFun hB ⟨p.val, hr p⟩) ⟨p'.val, hr p'⟩
  simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.smul_apply, Matrix.one_apply,
    smul_eq_mul] at hB' ⊢
  have e1 : ∀ q, A p q = B ⟨p.val, hr p⟩ q := fun q => hAB p _ rfl q
  have e2 : ∀ q, A p' q = B ⟨p'.val, hr p'⟩ q := fun q => hAB p' _ rfl q
  simp only [e1, e2]
  rw [hB']
  by_cases hpp : p = p'
  · subst hpp
    simp
  · have : (⟨p.val, hr p⟩ : Fin r') ≠ ⟨p'.val, hr p'⟩ := by
      intro hh
      exact hpp (Fin.ext (Fin.mk.inj hh))
    simp [hpp, this]

theorem RowEq.ker {r r' : ℕ} {A : Matrix (Fin r) (Fin 32) ℤ} {B : Matrix (Fin r') (Fin 32) ℤ}
    (h : RowEq A B) (P : (Fin 32 → ℚ) → Prop)
    (hP : ∀ z, (B.map (Int.cast : ℤ → ℚ)) *ᵥ z = 0 → P z) :
    ∀ z, (A.map (Int.cast : ℤ → ℚ)) *ᵥ z = 0 → P z := by
  obtain ⟨_, hr', hAB⟩ := h
  intro z hz
  apply hP z
  funext k
  have := congrFun hz ⟨k.val, hr' k⟩
  simp only [Matrix.mulVec, dotProduct, Matrix.map_apply, Pi.zero_apply] at this ⊢
  refine Eq.trans (Finset.sum_congr rfl ?_) this
  intro q _
  rw [hAB ⟨k.val, hr' k⟩ k rfl q]

theorem blockArr_C8 (a b i : ℕ) (h : i < a) : RowEq (blockArr a b i) C8 := by
  have e : blockRows a b i = 24 := by simp [blockRows, h]
  refine ⟨fun p => ?_, fun k => ?_, fun p k hpk q => ?_⟩
  · have := p.isLt
    omega
  · have := k.isLt
    omega
  · have hp : p.val < 24 := by omega
    have hk : (⟨p.val, hp⟩ : Fin 24) = k := Fin.ext hpk
    simp only [blockArr, Matrix.of_apply, dif_pos h, dif_pos hp, hk]

theorem blockArr_C19 (a b i : ℕ) (h0 : ¬ i < a) (h : i < a + b) : RowEq (blockArr a b i) C19 := by
  have e : blockRows a b i = 13 := by simp [blockRows, h0, h]
  refine ⟨fun p => ?_, fun k => ?_, fun p k hpk q => ?_⟩
  · have := p.isLt
    omega
  · have := k.isLt
    omega
  · have hp : p.val < 13 := by omega
    have hk : (⟨p.val, hp⟩ : Fin 13) = k := Fin.ext hpk
    simp only [blockArr, Matrix.of_apply, dif_neg h0, dif_pos h, dif_pos hp, hk]

theorem blockArr_W32 (a b i : ℕ) (h0 : ¬ i < a) (h : ¬ i < a + b) :
    RowEq (blockArr a b i) W32 := by
  have e : blockRows a b i = 32 := by simp [blockRows, h0, h]
  refine ⟨fun p => ?_, fun k => ?_, fun p k hpk q => ?_⟩
  · have := p.isLt
    omega
  · have := k.isLt
    omega
  · have hp : p.val < 32 := by omega
    have hk : (⟨p.val, hp⟩ : Fin 32) = k := Fin.ext hpk
    simp only [blockArr, Matrix.of_apply, dif_neg h0, dif_neg h, dif_pos hp, hk]

/-- The family of blocks indexed by `Fin N`. -/
def Cfam (a b N : ℕ) : (i : Fin N) → Matrix (Fin (blockRows a b i.val)) (Fin 32) ℤ :=
  fun i => blockArr a b i.val

theorem deficits_32N (N : ℕ) (W : Matrix (Fin N) (Fin N) ℤ) (hW : IsSignMat W)
    (hWW : W * W.transpose = (N : ℤ) • (1 : Matrix (Fin N) (Fin N) ℤ)) (d : ℕ)
    (h1 : 126 ≤ d) (h2 : d + 180 ≤ 19 * N) :
    ∃ (r : ℕ) (H : Matrix (Fin r) (Fin 32 × Fin N) ℤ),
      IsSignMat H ∧ H * H.transpose = ((32 * N : ℕ) : ℤ) • (1 : Matrix (Fin r) (Fin r) ℤ) ∧
        IsMaximal H ∧ r + d = 32 * N := by
  obtain ⟨a, b, hab, hle⟩ := frob_8_19 N d h1 h2
  have hN : 0 < N := by omega
  -- the blocks
  have hsignC : ∀ i : Fin N, IsSignMat (Cfam a b N i) := by
    intro i
    unfold Cfam
    by_cases e1 : i.val < a
    · exact (blockArr_C8 a b i.val e1).sign C8_sign
    · by_cases e2 : i.val < a + b
      · exact (blockArr_C19 a b i.val e1 e2).sign C19_sign
      · exact (blockArr_W32 a b i.val e1 e2).sign W32_sign
  have hgramC : ∀ i : Fin N, Cfam a b N i * (Cfam a b N i).transpose =
      ((32 : ℕ) : ℤ) • (1 : Matrix (Fin (blockRows a b i.val)) (Fin (blockRows a b i.val)) ℤ) := by
    intro i
    unfold Cfam
    by_cases e1 : i.val < a
    · exact (blockArr_C8 a b i.val e1).gram _ (by simpa using C8_orth)
    · by_cases e2 : i.val < a + b
      · exact (blockArr_C19 a b i.val e1 e2).gram _ (by simpa using C19_orth)
      · exact (blockArr_W32 a b i.val e1 e2).gram _ (by simpa using W32_orth)
  have hobs : KernelObstruction (Cfam a b N) := by
    apply obstruction_of_separating (Cfam a b N) (fun j => (uVec j : ℚ))
    · intro i z hz
      unfold Cfam at hz
      by_cases e1 : i.val < a
      · exact (blockArr_C8 a b i.val e1).ker (fun z => (fun j => (uVec j : ℚ)) ⬝ᵥ z = 0)
          (fun z hz => dot_ker C8 coefA C8_cert z hz) z hz
      · by_cases e2 : i.val < a + b
        · exact (blockArr_C19 a b i.val e1 e2).ker (fun z => (fun j => (uVec j : ℚ)) ⬝ᵥ z = 0)
            (fun z hz => dot_ker C19 coefB C19_cert z hz) z hz
        · exact (blockArr_W32 a b i.val e1 e2).ker (fun z => (fun j => (uVec j : ℚ)) ⬝ᵥ z = 0)
            (fun z hz => by rw [W32_ker z hz]; simp) z hz
    · intro s hs
      rw [dot_cast]
      exact_mod_cast u_sign_ne_zero s hs
  have hmax := combine_isMaximal W (Cfam a b N) hWW hN hobs
  have hsign := combine_sign W (Cfam a b N) hW hsignC
  have horth := combine_orth W (Cfam a b N) hWW hgramC
  have hrows := combine_rows (r := fun i : Fin N => blockRows a b i.val)
  have hsum : ∑ i : Fin N, blockRows a b i.val = 32 * N - d := by
    rw [Fin.sum_univ_eq_sum_range (fun i => blockRows a b i) N, sum_blockRows]
    omega
  refine ⟨Fintype.card (Σ i : Fin N, Fin (blockRows a b i.val)),
    (combine W (Cfam a b N)).submatrix (Fintype.equivFin (Σ i : Fin N, Fin (blockRows a b i.val))).symm id,
    ?_, ?_, ?_, ?_⟩
  · intro i j
    exact hsign _ _
  · ext i i'
    have h := congrFun (congrFun horth
      ((Fintype.equivFin (Σ i : Fin N, Fin (blockRows a b i.val))).symm i))
      ((Fintype.equivFin (Σ i : Fin N, Fin (blockRows a b i.val))).symm i')
    simpa [Matrix.mul_apply, Matrix.one_apply] using h
  · intro x hx h0
    apply hmax x hx
    funext s
    have := congrFun h0 (Fintype.equivFin (Σ i : Fin N, Fin (blockRows a b i.val)) s)
    simpa [Matrix.mulVec, dotProduct, Matrix.submatrix_apply] using this
  · rw [hrows, hsum]
    omega

theorem deficits_1024 (d : ℕ) (h1 : 126 ≤ d) (h2 : d ≤ 428) :
    ∃ (r : ℕ) (H : Matrix (Fin r) (Fin 32 × Fin 32) ℤ),
      IsSignMat H ∧ H * H.transpose = ((32 * 32 : ℕ) : ℤ) • (1 : Matrix (Fin r) (Fin r) ℤ) ∧
        IsMaximal H ∧ r + d = 32 * 32 :=
  deficits_32N 32 W32 W32_sign (by simpa using W32_orth) d h1 (by omega)

theorem deficits_1024_instance :
    ∃ (r : ℕ) (H : Matrix (Fin r) (Fin 32 × Fin 32) ℤ),
      IsSignMat H ∧ H * H.transpose = ((32 * 32 : ℕ) : ℤ) • (1 : Matrix (Fin r) (Fin r) ℤ) ∧
        IsMaximal H ∧ r + 126 = 32 * 32 :=
  deficits_1024 126 le_rfl (by norm_num)

theorem deficits_1024_instance_428 :
    ∃ (r : ℕ) (H : Matrix (Fin r) (Fin 32 × Fin 32) ℤ),
      IsSignMat H ∧ H * H.transpose = ((32 * 32 : ℕ) : ℤ) • (1 : Matrix (Fin r) (Fin r) ℤ) ∧
        IsMaximal H ∧ r + 428 = 32 * 32 :=
  deficits_1024 428 (by norm_num) le_rfl

end PrescribedMax
