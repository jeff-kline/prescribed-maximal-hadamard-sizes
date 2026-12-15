import PrescribedMax.Basic

/-!
# S1, S2: the reflection `G` and reflection of disjoint fours (Sections 3 and 4)
-/

namespace PrescribedMax

open Matrix

/-- The reflection `G = I - J/2` on four columns. -/
def G : Matrix (Fin 4) (Fin 4) ℚ := 1 - (1/2 : ℚ) • Matrix.of (fun _ _ => (1 : ℚ))

theorem G_apply (i j : Fin 4) : G i j = (if i = j then (1 : ℚ) else 0) - 1 / 2 := by
  simp [G, Matrix.one_apply]

theorem G_transpose : G.transpose = G := by
  ext i j
  rw [Matrix.transpose_apply, G_apply, G_apply]
  by_cases h : i = j
  · rw [if_pos h, if_pos h.symm]
  · rw [if_neg h, if_neg (Ne.symm h)]

theorem G_mul_self : G * G = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_four, G_apply, Matrix.one_apply] <;> norm_num

theorem G_sub_one_sq : (G - 1) * (G - 1) = (-2 : ℚ) • (G - 1) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_four, G_apply, Matrix.one_apply, Matrix.sub_apply] <;>
    norm_num

theorem minus_even_iff (c : Fin 4 → ℤ) (hc : IsSignVec c) :
    Even (Finset.univ.filter (fun i => c i = -1)).card ↔ (4 : ℤ) ∣ ∑ i, c i := by
  simp only [Finset.card_filter, Fin.sum_univ_four]
  rcases hc 0 with h0 | h0 <;> rcases hc 1 with h1 | h1 <;> rcases hc 2 with h2 | h2 <;>
    rcases hc 3 with h3 | h3 <;> simp [h0, h1, h2, h3, Nat.even_iff] <;> omega

theorem G_mulVec (c : Fin 4 → ℤ) :
    G *ᵥ (fun i => (c i : ℚ)) = fun i => (c i : ℚ) - (1 / 2) * ∑ j, (c j : ℚ) := by
  funext i
  fin_cases i <;>
    simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four, G_apply] <;> ring

theorem G_sign_even (c : Fin 4 → ℤ) (hc : IsSignVec c) (h : (4 : ℤ) ∣ ∑ i, c i) :
    ∃ c' : Fin 4 → ℤ, IsSignVec c' ∧ G *ᵥ (fun i => (c i : ℚ)) = fun i => (c' i : ℚ) := by
  rw [Fin.sum_univ_four] at h
  obtain ⟨t, ht⟩ := h
  refine ⟨fun i => c i - 2 * t, ?_, ?_⟩
  · intro i
    have h0 := hc 0
    have h1 := hc 1
    have h2 := hc 2
    have h3 := hc 3
    fin_cases i <;> simp <;> omega
  · rw [G_mulVec]
    funext i
    have : (∑ j, (c j : ℚ)) = 4 * (t : ℚ) := by
      rw [Fin.sum_univ_four]
      have := congrArg (Int.cast : ℤ → ℚ) ht
      push_cast at this
      linarith
    rw [this]
    push_cast
    ring

theorem G_sign_odd (c : Fin 4 → ℤ) (hc : IsSignVec c) (h : ¬ (4 : ℤ) ∣ ∑ i, c i) :
    ∃ k : Fin 4, ∃ e : ℤ, (e = 2 ∨ e = -2) ∧
      G *ᵥ (fun i => (c i : ℚ)) = fun i => if i = k then (e : ℚ) else 0 := by
  rw [G_mulVec]
  rw [Fin.sum_univ_four] at h
  rcases hc 0 with h0 | h0 <;> rcases hc 1 with h1 | h1 <;> rcases hc 2 with h2 | h2 <;>
    rcases hc 3 with h3 | h3 <;> rw [h0, h1, h2, h3] at h <;>
    first
    | exact absurd (by decide) h
    | (refine ⟨0, -2, by norm_num, ?_⟩; funext i; fin_cases i <;>
        simp [h0, h1, h2, h3, Fin.sum_univ_four] <;> norm_num; done)
    | (refine ⟨1, -2, by norm_num, ?_⟩; funext i; fin_cases i <;>
        simp [h0, h1, h2, h3, Fin.sum_univ_four] <;> norm_num; done)
    | (refine ⟨2, -2, by norm_num, ?_⟩; funext i; fin_cases i <;>
        simp [h0, h1, h2, h3, Fin.sum_univ_four] <;> norm_num; done)
    | (refine ⟨3, -2, by norm_num, ?_⟩; funext i; fin_cases i <;>
        simp [h0, h1, h2, h3, Fin.sum_univ_four] <;> norm_num; done)
    | (refine ⟨0, 2, by norm_num, ?_⟩; funext i; fin_cases i <;>
        simp [h0, h1, h2, h3, Fin.sum_univ_four] <;> norm_num; done)
    | (refine ⟨1, 2, by norm_num, ?_⟩; funext i; fin_cases i <;>
        simp [h0, h1, h2, h3, Fin.sum_univ_four] <;> norm_num; done)
    | (refine ⟨2, 2, by norm_num, ?_⟩; funext i; fin_cases i <;>
        simp [h0, h1, h2, h3, Fin.sum_univ_four] <;> norm_num; done)
    | (refine ⟨3, 2, by norm_num, ?_⟩; funext i; fin_cases i <;>
        simp [h0, h1, h2, h3, Fin.sum_univ_four] <;> norm_num; done)

section Reflect

variable {n : Type*} [Fintype n] [DecidableEq n] {ι : Type*} [Fintype ι]

/-- The matrix acting as `G` on the range of each embedding `q t` and as the identity elsewhere. -/
def reflectMat (q : ι → (Fin 4 ↪ n)) : Matrix n n ℚ :=
  1 + ∑ t : ι, ∑ a : Fin 4, ∑ b : Fin 4,
    Matrix.single (q t a) (q t b) (G a b - (if a = b then (1 : ℚ) else 0))

/-- Column selection matrix of the `t`-th four. -/
def selMat (q : ι → (Fin 4 ↪ n)) (t : ι) : Matrix n (Fin 4) ℚ :=
  Matrix.of fun x a => if q t a = x then 1 else 0

theorem reflectMat_eq (q : ι → (Fin 4 ↪ n)) :
    reflectMat q = 1 + ∑ t, selMat q t * (G - 1) * (selMat q t).transpose := by
  unfold reflectMat
  congr 1
  apply Finset.sum_congr rfl
  intro t _
  ext x y
  simp only [selMat, Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply, Matrix.sum_apply,
    Matrix.single_apply, Matrix.sub_apply, Matrix.one_apply, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro b _
  split_ifs <;> simp_all

theorem sel_gram (q : ι → (Fin 4 ↪ n)) (t : ι) :
    (selMat q t).transpose * selMat q t = 1 := by
  ext a b
  simp only [selMat, Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply, Matrix.one_apply]
  by_cases hab : a = b
  · subst hab
    simp
  · rw [if_neg hab]
    apply Finset.sum_eq_zero
    intro x _
    by_cases hx : q t a = x
    · have : ¬ q t b = x := fun e => hab ((q t).injective (hx.trans e.symm))
      simp [this]
    · simp [hx]

theorem sel_off (q : ι → (Fin 4 ↪ n))
    (hq : ∀ s t, s ≠ t → Disjoint (Set.range (q s)) (Set.range (q t))) (s t : ι) (hst : s ≠ t) :
    (selMat q s).transpose * selMat q t = 0 := by
  ext a b
  simp only [selMat, Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply, Matrix.zero_apply]
  apply Finset.sum_eq_zero
  intro x _
  by_cases hx : q s a = x
  · have : ¬ q t b = x := by
      intro e
      exact (Set.disjoint_left.1 (hq s t hst)) (Set.mem_range_self a) ⟨b, hx ▸ e⟩
    simp [this]
  · simp [hx]

theorem reflectMat_transpose (q : ι → (Fin 4 ↪ n)) :
    (reflectMat q).transpose = reflectMat q := by
  rw [reflectMat_eq]
  simp only [Matrix.transpose_add, Matrix.transpose_sum, Matrix.transpose_mul,
    Matrix.transpose_sub, Matrix.transpose_one, Matrix.transpose_transpose, G_transpose,
    Matrix.mul_assoc]

theorem reflectMat_mul_self (q : ι → (Fin 4 ↪ n))
    (hq : ∀ s t, s ≠ t → Disjoint (Set.range (q s)) (Set.range (q t))) :
    reflectMat q * reflectMat q = 1 := by
  obtain ⟨P, hP⟩ : ∃ P : ι → Matrix n n ℚ,
      ∀ t, P t = selMat q t * (G - 1) * (selMat q t).transpose := ⟨_, fun _ => rfl⟩
  have hR : reflectMat q = 1 + ∑ t, P t := by
    rw [reflectMat_eq]
    simp only [hP]
  have hdiag : ∀ s, P s * P s = (-2 : ℚ) • P s := by
    intro s
    have e : P s * P s = selMat q s * ((G - 1) * ((selMat q s).transpose * selMat q s) * (G - 1))
        * (selMat q s).transpose := by
      simp only [hP, Matrix.mul_assoc]
    rw [e, sel_gram q s, Matrix.mul_one, G_sub_one_sq]
    simp only [hP, Matrix.mul_smul, Matrix.smul_mul]
  have hoff : ∀ s t, s ≠ t → P s * P t = 0 := by
    intro s t hst
    have e : P s * P t = selMat q s * ((G - 1) * ((selMat q s).transpose * selMat q t) * (G - 1))
        * (selMat q t).transpose := by
      simp only [hP, Matrix.mul_assoc]
    rw [e, sel_off q hq s t hst]
    simp
  have hSS : (∑ t, P t) * (∑ t, P t) = (-2 : ℚ) • ∑ t, P t := by
    rw [Finset.sum_mul_sum, Finset.smul_sum]
    apply Finset.sum_congr rfl
    intro s _
    rw [Finset.sum_eq_single s (fun t _ ht => hoff s t (Ne.symm ht)) (by simp)]
    exact hdiag s
  rw [hR]
  calc (1 + ∑ t, P t) * (1 + ∑ t, P t)
      = 1 + ∑ t, P t + ∑ t, P t + (∑ t, P t) * (∑ t, P t) := by noncomm_ring
    _ = 1 := by
      rw [hSS]
      first
      | module
      | (rw [neg_smul, two_smul]; abel)

end Reflect

theorem gram_reflect {m n : Type*} [Fintype n] [DecidableEq n] (A : Matrix m n ℚ)
    (Q : Matrix n n ℚ) (hQt : Q.transpose = Q) (hQ : Q * Q = 1) :
    (A * Q) * (A * Q).transpose = A * A.transpose := by
  rw [Matrix.transpose_mul, hQt]
  calc A * Q * (Q * A.transpose) = A * (Q * Q) * A.transpose := by simp only [Matrix.mul_assoc]
    _ = A * A.transpose := by rw [hQ, Matrix.mul_one]

/-- A row orthogonal to a reflected column corresponds to an unreflected one.  This holds for
every matrix `Q`; the brief's hypotheses `Qᵀ = Q`, `Q * Q = 1` are not needed. -/
theorem orth_reflect_iff {n : Type*} [Fintype n] (Q : Matrix n n ℚ) (r c : n → ℚ) :
    (Q.transpose *ᵥ r) ⬝ᵥ c = 0 ↔ r ⬝ᵥ (Q *ᵥ c) = 0 := by
  rw [Matrix.mulVec_transpose, Matrix.dotProduct_mulVec]


/-- A rectangular Gram identity over `ℤ` transfers to `ℚ`. -/
theorem map_cast_gram_rect {m n : Type*} [Fintype m] [DecidableEq m] [Fintype n]
    (A : Matrix m n ℤ) (c : ℤ) (h : A * A.transpose = c • (1 : Matrix m m ℤ)) :
    (A.map (Int.cast : ℤ → ℚ)) * (A.map (Int.cast : ℤ → ℚ)).transpose
      = (c : ℚ) • (1 : Matrix m m ℚ) := by
  ext i j
  have h' := congrArg (Int.cast : ℤ → ℚ) (congrFun (congrFun h i) j)
  simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.map_apply, Matrix.smul_apply,
    Matrix.one_apply, smul_eq_mul] at h' ⊢
  by_cases hij : i = j
  · subst hij
    simpa using h'
  · simpa [hij] using h'

/-- Reflect disjoint fours and keep the rows that remain `±1`: an orthogonal `±1` array remains.
The rows of `B` are the reflected rows of `A` indexed by `keep`. -/
theorem reflect_keep {m n : Type*} [Fintype m] [DecidableEq m] [Fintype n] [DecidableEq n]
    {ι : Type*} [Fintype ι]
    (A : Matrix m n ℤ) (hA : IsSignMat A)
    (hAA : A * A.transpose = (Fintype.card n : ℤ) • (1 : Matrix m m ℤ))
    (q : ι → (Fin 4 ↪ n)) (hq : ∀ s t, s ≠ t → Disjoint (Set.range (q s)) (Set.range (q t)))
    (keep : Finset m)
    (hkeep : ∀ i ∈ keep, ∃ row : n → ℤ, IsSignVec row ∧
        (A.map (Int.cast : ℤ → ℚ) * reflectMat q) i = fun j => (row j : ℚ)) :
    ∃ B : Matrix keep n ℤ, IsSignMat B ∧
      B * B.transpose = (Fintype.card n : ℤ) • (1 : Matrix keep keep ℤ) ∧
      ∀ (i : keep) (j : n), (B i j : ℚ) = (A.map (Int.cast : ℤ → ℚ) * reflectMat q) i j := by
  classical
  choose! row hrow using hkeep
  obtain ⟨M, hMdef⟩ : ∃ M : Matrix m n ℚ, M = A.map (Int.cast : ℤ → ℚ) * reflectMat q :=
    ⟨_, rfl⟩
  have hMr : ∀ i ∈ keep, ∀ j, M i j = (row i j : ℚ) := fun i hi j => by
    rw [hMdef]
    exact congrFun (hrow i hi).2 j
  have hG : M * M.transpose = (A.map (Int.cast : ℤ → ℚ)) * (A.map (Int.cast : ℤ → ℚ)).transpose := by
    rw [hMdef]
    exact gram_reflect _ _ (reflectMat_transpose q) (reflectMat_mul_self q hq)
  refine ⟨Matrix.of fun i j => row i.1 j, ?_, ?_, ?_⟩
  · intro i j
    exact (hrow i.1 i.2).1 j
  · ext i i'
    have h1 := congrFun (congrFun hG i.1) i'.1
    simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.map_apply] at h1
    simp only [hMr i.1 i.2, hMr i'.1 i'.2] at h1
    have e : ∑ j, row i.1 j * row i'.1 j = ∑ j, A i.1 j * A i'.1 j := by
      apply Int.cast_injective (α := ℚ)
      push_cast
      exact h1
    have h2 := congrFun (congrFun hAA i.1) i'.1
    simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.smul_apply, Matrix.one_apply,
      smul_eq_mul] at h2
    simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply, Matrix.smul_apply,
      Matrix.one_apply, smul_eq_mul]
    rw [e, h2]
    by_cases hii : i = i'
    · subst hii
      simp
    · have : (i : m) ≠ i' := fun h => hii (Subtype.ext h)
      simp [hii, this]
  · intro i j
    rw [← hMdef]
    simp only [Matrix.of_apply]
    rw [hMr i.1 i.2 j]

/-- The deficit grows by the number of discarded rows.  The bound `card m ≤ card n` is a rank
argument and needs `n` nonempty. -/
theorem reflect_keep_card {m n : Type*} [Fintype m] [DecidableEq m] [Fintype n]
    (A : Matrix m n ℤ) (hn : 0 < Fintype.card n)
    (hAA : A * A.transpose = (Fintype.card n : ℤ) • (1 : Matrix m m ℤ)) (keep : Finset m) :
    Fintype.card m ≤ Fintype.card n ∧ Fintype.card keep = keep.card ∧
      Fintype.card n - keep.card = (Fintype.card n - Fintype.card m) + (Fintype.card m - keep.card) := by
  have hc : ((Fintype.card n : ℤ) : ℚ) ≠ 0 := by
    have : (0 : ℚ) < ((Fintype.card n : ℤ) : ℚ) := by exact_mod_cast hn
    exact this.ne'
  have hG := map_cast_gram_rect A _ hAA
  have hinj : Function.Injective (Matrix.mulVecLin (A.map (Int.cast : ℤ → ℚ)).transpose) := by
    rw [injective_iff_map_eq_zero]
    intro x hx
    rw [Matrix.mulVecLin_apply] at hx
    have h1 : ((A.map (Int.cast : ℤ → ℚ)) * (A.map (Int.cast : ℤ → ℚ)).transpose) *ᵥ x = 0 := by
      rw [← Matrix.mulVec_mulVec, hx, Matrix.mulVec_zero]
    rw [hG, Matrix.smul_mulVec, Matrix.one_mulVec] at h1
    rcases smul_eq_zero.1 h1 with h | h
    · exact absurd h hc
    · exact h
  have hle := LinearMap.finrank_le_finrank_of_injective hinj
  rw [Module.finrank_fintype_fun_eq_card, Module.finrank_fintype_fun_eq_card] at hle
  have hk : keep.card ≤ Fintype.card m := by
    simpa using Finset.card_le_univ keep
  refine ⟨hle, by simp, ?_⟩
  omega

end PrescribedMax
