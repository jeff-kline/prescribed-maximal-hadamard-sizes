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
  intro z hz s hs heq
  have h0 : u ⬝ᵥ (∑ i, z i) = 0 := by
    have : ∀ i, u ⬝ᵥ z i = 0 := fun i => hu i (z i) (hz i)
    simp only [dotProduct, Finset.sum_apply, Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_eq_zero
    intro i _
    have := this i
    simpa [dotProduct] using this
  rw [← heq] at h0
  exact hsep s hs h0

theorem combine_sign (W : Matrix (Fin N) (Fin N) ℤ) (C : (i : Fin N) → Matrix (Fin (r i)) (Fin m) ℤ)
    (hW : IsSignMat W) (hC : ∀ i, IsSignMat (C i)) : IsSignMat (combine W C) := by
  rintro ⟨i, k⟩ ⟨α, β⟩
  simp only [combine, Matrix.of_apply]
  rcases hC i k α with h | h <;> rcases hW i β with h' | h' <;> simp [h, h']

theorem combine_orth (W : Matrix (Fin N) (Fin N) ℤ) (C : (i : Fin N) → Matrix (Fin (r i)) (Fin m) ℤ)
    (hWW : W * W.transpose = (N : ℤ) • (1 : Matrix (Fin N) (Fin N) ℤ))
    (hC : ∀ i, C i * (C i).transpose = (m : ℤ) • (1 : Matrix (Fin (r i)) (Fin (r i)) ℤ)) :
    combine W C * (combine W C).transpose =
      ((m * N : ℕ) : ℤ) • (1 : Matrix (Σ i, Fin (r i)) (Σ i, Fin (r i)) ℤ) := by
  ext ⟨i, k⟩ ⟨i', k'⟩
  have hβ : ∑ β, W i β * W i' β = if i = i' then (N : ℤ) else 0 := by
    have h := congrFun (congrFun hWW i) i'
    simpa [Matrix.mul_apply, Matrix.transpose_apply, Matrix.one_apply] using h
  have hα : ∀ α : Fin m, ∑ β, C i k α * W i β * (C i' k' α * W i' β) =
      (C i k α * C i' k' α) * (if i = i' then (N : ℤ) else 0) := by
    intro α
    rw [← hβ, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro β _
    ring
  simp only [Matrix.mul_apply, Matrix.transpose_apply, combine, Matrix.of_apply,
    Matrix.smul_apply, Matrix.one_apply, smul_eq_mul, Fintype.sum_prod_type]
  simp only [hα]
  by_cases hii : i = i'
  · subst hii
    have h := congrFun (congrFun (hC i) k) k'
    simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.smul_apply, Matrix.one_apply,
      smul_eq_mul] at h
    have e : ∑ α, C i k α * C i k' α * (if i = i then (N : ℤ) else 0) =
        (∑ α, C i k α * C i k' α) * N := by
      rw [← Finset.sum_mul]
      simp
    rw [e, h]
    by_cases hkk : k = k'
    · subst hkk
      simp
    · have hne : (⟨i, k⟩ : Σ i, Fin (r i)) ≠ ⟨i, k'⟩ := by
        intro hh
        exact hkk (eq_of_heq (Sigma.mk.inj hh).2)
      simp [hkk, hne]
  · have hne : (⟨i, k⟩ : Σ i, Fin (r i)) ≠ ⟨i', k'⟩ := by
      intro hh
      exact hii (Sigma.mk.inj hh).1
    simp [hii, hne]

theorem combine_rows : Fintype.card (Σ i, Fin (r i)) = ∑ i, r i := by
  simp [Fintype.card_sigma]

/-- Column orthogonality over `ℚ`, from row orthogonality of a square `W`. -/
theorem col_orth (W : Matrix (Fin N) (Fin N) ℤ) (hN : 0 < N)
    (hWW : W * W.transpose = (N : ℤ) • (1 : Matrix (Fin N) (Fin N) ℤ)) (β0 β : Fin N) :
    ∑ i, (W i β0 : ℚ) * W i β = if β0 = β then (N : ℚ) else 0 := by
  have hNq : (N : ℚ) ≠ 0 := by exact_mod_cast hN.ne'
  have h1 := map_cast_gram W (N : ℤ) hWW
  have h1' : (W.map (Int.cast : ℤ → ℚ)) * (W.map (Int.cast : ℤ → ℚ)).transpose =
      (N : ℚ) • (1 : Matrix (Fin N) (Fin N) ℚ) := by simpa using h1
  have hinv : (W.map (Int.cast : ℤ → ℚ)) * (((N : ℚ)⁻¹) • (W.map (Int.cast : ℤ → ℚ)).transpose)
      = 1 := by
    rw [Matrix.mul_smul, h1', smul_smul, inv_mul_cancel₀ hNq, one_smul]
  have hcomm := mul_eq_one_comm.1 hinv
  have h2 : (W.map (Int.cast : ℤ → ℚ)).transpose * (W.map (Int.cast : ℤ → ℚ))
      = (N : ℚ) • (1 : Matrix (Fin N) (Fin N) ℚ) := by
    have : (N : ℚ) • (((N : ℚ)⁻¹) • (W.map (Int.cast : ℤ → ℚ)).transpose
        * (W.map (Int.cast : ℤ → ℚ))) = (N : ℚ) • (1 : Matrix (Fin N) (Fin N) ℚ) := by
      rw [hcomm]
    rw [Matrix.smul_mul, smul_smul, mul_inv_cancel₀ hNq, one_smul] at this
    exact this
  have h3 := congrFun (congrFun h2 β0) β
  simpa [Matrix.mul_apply, Matrix.transpose_apply, Matrix.map_apply, Matrix.one_apply] using h3

theorem combine_isMaximal (W : Matrix (Fin N) (Fin N) ℤ)
    (C : (i : Fin N) → Matrix (Fin (r i)) (Fin m) ℤ)
    (hWW : W * W.transpose = (N : ℤ) • (1 : Matrix (Fin N) (Fin N) ℤ))
    (hN : 0 < N) (hobs : KernelObstruction C) : IsMaximal (combine W C) := by
  intro x hx hx0
  have hNq : (N : ℚ) ≠ 0 := by exact_mod_cast hN.ne'
  let β0 : Fin N := ⟨0, hN⟩
  obtain ⟨z, hz⟩ : ∃ z : Fin N → Fin m → ℚ, ∀ i α,
      z i α = ((W i β0 : ℚ) / N) * ∑ β, (x (α, β) : ℚ) * W i β :=
    ⟨fun i α => ((W i β0 : ℚ) / N) * ∑ β, (x (α, β) : ℚ) * W i β, fun _ _ => rfl⟩
  have hzk : ∀ i, ((C i).map (Int.cast : ℤ → ℚ)) *ᵥ z i = 0 := by
    intro i
    funext k
    have h0 := congrFun hx0 ⟨i, k⟩
    simp only [Matrix.mulVec, dotProduct, combine, Matrix.of_apply, Pi.zero_apply,
      Fintype.sum_prod_type] at h0
    have h0q : ((∑ α, ∑ β, C i k α * W i β * x (α, β) : ℤ) : ℚ) = 0 := by
      rw [h0]
      simp
    push_cast at h0q
    simp only [Matrix.mulVec, dotProduct, Matrix.map_apply, Pi.zero_apply, hz]
    have e : ∑ α, (C i k α : ℚ) * (((W i β0 : ℚ) / N) * ∑ β, (x (α, β) : ℚ) * W i β) =
        ((W i β0 : ℚ) / N) * ∑ α, ∑ β, (C i k α : ℚ) * W i β * x (α, β) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro α _
      simp only [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro β _
      ring
    rw [e, h0q, mul_zero]
  have hsum : (fun α => ((x (α, β0) : ℤ) : ℚ)) = ∑ i, z i := by
    funext α
    rw [Finset.sum_apply]
    simp only [hz]
    have e : ∑ i, ((W i β0 : ℚ) / N) * ∑ β, (x (α, β) : ℚ) * W i β =
        ∑ β, (x (α, β) : ℚ) * ((1 / (N : ℚ)) * ∑ i, (W i β0 : ℚ) * W i β) := by
      simp only [Finset.mul_sum]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro β _
      apply Finset.sum_congr rfl
      intro i _
      ring
    rw [e]
    simp only [col_orth W hN hWW β0, mul_ite, mul_zero, Finset.sum_ite_eq, Finset.mem_univ,
      if_true]
    rw [one_div, inv_mul_cancel₀ hNq, mul_one]
  exact hobs z hzk (fun α => x (α, β0)) (fun α => hx (α, β0)) hsum

end PrescribedMax
