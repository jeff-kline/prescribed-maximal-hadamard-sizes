import PrescribedMax.Basic

/-!
# S7, S8: admissible levels and squared deviations (Lemma 11)
-/

namespace PrescribedMax

open Matrix

/-- Marked positions in the sense `z ≠ 0` (`y = 2 z` on these halves). -/
def markedNZ {L : ℕ} (c : Fin L → ℚ) (ξ : ℚ) : Finset (Fin L) :=
  Finset.univ.filter (fun i => c i + ξ ≠ 0)

/-- Marked positions in the sense `|z| < b`. -/
def markedLt {L : ℕ} (c : Fin L → ℚ) (b : ℕ) (ξ : ℚ) : Finset (Fin L) :=
  Finset.univ.filter (fun i => |c i + ξ| < 2 * b)

/-- A level `ξ` is admissible: the shifted vector stays within `[-2b, 2b]` and a strict majority of
positions are unmarked. -/
def Admissible (L : ℕ) (c : Fin L → ℚ) (b : ℕ) (marked : ℚ → Finset (Fin L)) (ξ : ℚ) : Prop :=
  (∀ i, |c i + ξ| ≤ 2 * b) ∧ L < 2 * (Finset.univ \ marked ξ).card

theorem admissible_of_few (L : ℕ) (c : Fin L → ℚ) (b : ℕ) (marked : ℚ → Finset (Fin L)) (ξ : ℚ)
    (hbd : ∀ i, |c i + ξ| ≤ 2 * b) (hfew : 2 * (marked ξ).card < L) :
    Admissible L c b marked ξ := by
  refine ⟨hbd, ?_⟩
  rw [Finset.card_univ_sdiff, Fintype.card_fin]
  omega

/-- Two strict majorities share a position. -/
theorem exists_common (L : ℕ) (A B : Finset (Fin L)) (hA : L < 2 * A.card) (hB : L < 2 * B.card) :
    ∃ i, i ∈ A ∧ i ∈ B := by
  have h1 := Finset.card_union_add_card_inter A B
  have h2 : (A ∪ B).card ≤ L := by simpa using Finset.card_le_univ (A ∪ B)
  have h3 : 0 < (A ∩ B).card := by omega
  obtain ⟨i, hi⟩ := Finset.card_pos.1 h3
  exact ⟨i, (Finset.mem_inter.1 hi).1, (Finset.mem_inter.1 hi).2⟩

theorem marked_unique_NZ (L : ℕ) (c : Fin L → ℚ) (b : ℕ) (ξ ξ' : ℚ)
    (h : Admissible L c b (markedNZ c) ξ) (h' : Admissible L c b (markedNZ c) ξ') :
    markedNZ c ξ = markedNZ c ξ' := by
  obtain ⟨hb1, hm1⟩ := h
  obtain ⟨hb2, hm2⟩ := h'
  obtain ⟨i, hi, hi'⟩ := exists_common L _ _ hm1 hm2
  simp only [Finset.mem_sdiff, Finset.mem_univ, true_and, markedNZ, Finset.mem_filter, ne_eq,
    not_not] at hi hi'
  have : ξ = ξ' := by linarith
  rw [this]

theorem marked_unique_Lt (L : ℕ) (c : Fin L → ℚ) (b : ℕ) (ξ ξ' : ℚ)
    (h : Admissible L c b (markedLt c b) ξ) (h' : Admissible L c b (markedLt c b) ξ') :
    markedLt c b ξ = markedLt c b ξ' := by
  obtain ⟨hb1, hm1⟩ := h
  obtain ⟨hb2, hm2⟩ := h'
  obtain ⟨i, hi, hi'⟩ := exists_common L _ _ hm1 hm2
  simp only [Finset.mem_sdiff, Finset.mem_univ, true_and, markedLt, Finset.mem_filter,
    not_lt] at hi hi'
  have bd : ∀ j, -(2 * (b : ℚ)) ≤ c j + ξ ∧ c j + ξ ≤ 2 * b := fun j => abs_le.1 (hb1 j)
  have bd' : ∀ j, -(2 * (b : ℚ)) ≤ c j + ξ' ∧ c j + ξ' ≤ 2 * b := fun j => abs_le.1 (hb2 j)
  have a1 : c i + ξ = 2 * b ∨ c i + ξ = -(2 * (b : ℚ)) := by
    rcases abs_cases (c i + ξ) with ⟨e1, e2⟩ | ⟨e1, e2⟩
    · left
      linarith [(bd i).2]
    · right
      linarith [(bd i).1]
  have a2 : c i + ξ' = 2 * b ∨ c i + ξ' = -(2 * (b : ℚ)) := by
    rcases abs_cases (c i + ξ') with ⟨e1, e2⟩ | ⟨e1, e2⟩
    · left
      linarith [(bd' i).2]
    · right
      linarith [(bd' i).1]
  rcases a1 with e1 | e1 <;> rcases a2 with e2 | e2
  · have : ξ = ξ' := by linarith
    rw [this]
  · ext j
    simp only [markedLt, Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · intro hj
      exfalso
      have := abs_lt.1 hj
      linarith [(bd j).1, (bd j).2, (bd' j).1, (bd' j).2]
    · intro hj
      exfalso
      have := abs_lt.1 hj
      linarith [(bd j).1, (bd j).2, (bd' j).1, (bd' j).2]
  · ext j
    simp only [markedLt, Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · intro hj
      exfalso
      have := abs_lt.1 hj
      linarith [(bd j).1, (bd j).2, (bd' j).1, (bd' j).2]
    · intro hj
      exfalso
      have := abs_lt.1 hj
      linarith [(bd j).1, (bd j).2, (bd' j).1, (bd' j).2]
  · have : ξ = ξ' := by linarith
    rw [this]

/-- If `v` is a most frequent value of `y` and `a` entries differ from it,
the squared deviation from the mean is at least `a / 2`. -/
theorem dev_ge_half (L : ℕ) (hL : 0 < L) (y : Fin L → ℤ) (v : ℤ)
    (hv : ∀ w, (Finset.univ.filter (fun i => y i = w)).card ≤
      (Finset.univ.filter (fun i => y i = v)).card) :
    ((Finset.univ.filter (fun i => y i ≠ v)).card : ℚ) ≤
      2 * ∑ i, ((y i : ℚ) - (∑ k, (y k : ℚ)) / L) ^ 2 := by
  classical
  have hLq : (0 : ℚ) < L := by exact_mod_cast hL
  have hLne : (L : ℚ) ≠ 0 := hLq.ne'
  obtain ⟨g, hg⟩ : ∃ g : Fin L → ℚ, ∀ i, g i = (y i : ℚ) - (∑ k, (y k : ℚ)) / L :=
    ⟨fun i => (y i : ℚ) - (∑ k, (y k : ℚ)) / L, fun _ => rfl⟩
  have hg0 : ∑ k, g k = 0 := by
    simp only [hg, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul]
    first
    | (field_simp; ring)
    | field_simp
  have hdiff : ∀ i k, (y i : ℚ) - y k = g i - g k := by
    intro i k
    rw [hg i, hg k]
    ring
  have h1 : ∀ i, ∑ k, (g i - g k) ^ 2 = L * g i ^ 2 + ∑ k, g k ^ 2 := by
    intro i
    have e : ∀ k, (g i - g k) ^ 2 = g i ^ 2 - 2 * g i * g k + g k ^ 2 := fun k => by ring
    simp only [e, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, hg0,
      Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    ring
  have hA : ∑ i, ∑ k, ((y i : ℚ) - y k) ^ 2 = 2 * L * ∑ i, g i ^ 2 := by
    simp only [hdiff, h1, Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_const,
      Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    ring
  have hsum : ∀ w : ℤ, (Finset.univ.filter (fun k => y k ≠ w)).card +
      (Finset.univ.filter (fun k => y k = w)).card = L := by
    intro w
    have h := Finset.card_filter_add_card_filter_not (s := (Finset.univ : Finset (Fin L)))
      (fun k => y k = w)
    rw [add_comm]
    simpa using h
  have hcard : ∀ i, (Finset.univ.filter (fun k => y k ≠ v)).card ≤
      (Finset.univ.filter (fun k => y k ≠ y i)).card := by
    intro i
    have a1 := hsum v
    have a2 := hsum (y i)
    have a3 := hv (y i)
    omega
  have hlow : ∀ i, ((Finset.univ.filter (fun k => y k ≠ v)).card : ℚ) ≤
      ∑ k, ((y i : ℚ) - y k) ^ 2 := by
    intro i
    have h1' : ∀ k, (if y k ≠ y i then (1 : ℚ) else 0) ≤ ((y i : ℚ) - y k) ^ 2 := by
      intro k
      by_cases hk : y k = y i
      · simp [hk]
      · have hk' : y k ≠ y i := hk
        rw [if_pos hk']
        have hne : y i - y k ≠ 0 := sub_ne_zero.2 (Ne.symm hk)
        have hpos : 0 < (y i - y k) ^ 2 :=
          lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 hne))
        have hone : (1 : ℤ) ≤ (y i - y k) ^ 2 := by omega
        exact_mod_cast hone
    calc ((Finset.univ.filter (fun k => y k ≠ v)).card : ℚ)
        ≤ ((Finset.univ.filter (fun k => y k ≠ y i)).card : ℚ) := by exact_mod_cast hcard i
      _ = ∑ k, (if y k ≠ y i then (1 : ℚ) else 0) := by rw [Finset.sum_boole]
      _ ≤ ∑ k, ((y i : ℚ) - y k) ^ 2 := Finset.sum_le_sum (fun k _ => h1' k)
  have hmain : (L : ℚ) * ((Finset.univ.filter (fun k => y k ≠ v)).card : ℚ) ≤
      ∑ i, ∑ k, ((y i : ℚ) - y k) ^ 2 := by
    calc (L : ℚ) * ((Finset.univ.filter (fun k => y k ≠ v)).card : ℚ)
        = ∑ _i : Fin L, ((Finset.univ.filter (fun k => y k ≠ v)).card : ℚ) := by
          simp [Finset.sum_const, nsmul_eq_mul]
      _ ≤ ∑ i, ∑ k, ((y i : ℚ) - y k) ^ 2 := Finset.sum_le_sum (fun i _ => hlow i)
  have hgoal : ∑ i, ((y i : ℚ) - (∑ k, (y k : ℚ)) / L) ^ 2 = ∑ i, g i ^ 2 := by
    apply Finset.sum_congr rfl
    intro i _
    rw [hg i]
  rw [hgoal]
  rw [hA] at hmain
  have : (L : ℚ) * ((Finset.univ.filter (fun k => y k ≠ v)).card : ℚ) ≤
      (L : ℚ) * (2 * ∑ i, g i ^ 2) := by linarith
  exact le_of_mul_le_mul_left this hLq

/-- Two adjacent values: the squared deviation is `j (L - j) / L` where `j` counts the upper value. -/
theorem dev_two_values (L : ℕ) (hL : 0 < L) (y : Fin L → ℤ) (w : ℤ)
    (hy : ∀ i, y i = w ∨ y i = w + 1) (j : ℕ)
    (hj : j = (Finset.univ.filter (fun i => y i = w + 1)).card) :
    ∑ i, ((y i : ℚ) - (∑ k, (y k : ℚ)) / L) ^ 2 = (j : ℚ) * (L - j) / L := by
  classical
  have hLq : (0 : ℚ) < L := by exact_mod_cast hL
  have hLne : (L : ℚ) ≠ 0 := hLq.ne'
  have hjle : j ≤ L := by
    rw [hj]
    simpa using Finset.card_le_univ (Finset.univ.filter (fun i => y i = w + 1))
  have hy' : ∀ i, (y i : ℚ) = w + (if y i = w + 1 then 1 else 0) := by
    intro i
    rcases hy i with h | h
    · have hne : ¬ (y i = w + 1) := by omega
      rw [if_neg hne, h]
      simp
    · rw [if_pos h, h]
      simp
  have hS : ∑ k, (y k : ℚ) = L * w + j := by
    calc ∑ k, (y k : ℚ) = ∑ k, ((w : ℚ) + (if y k = w + 1 then 1 else 0)) :=
          Finset.sum_congr rfl (fun k _ => hy' k)
      _ = L * w + j := by
          rw [Finset.sum_add_distrib, Finset.sum_boole]
          simp [hj]
  have hterm : ∀ i, ((y i : ℚ) - (∑ k, (y k : ℚ)) / L) ^ 2 =
      if y i = w + 1 then (1 - (j : ℚ) / L) ^ 2 else ((j : ℚ) / L) ^ 2 := by
    intro i
    rw [hS]
    rcases hy i with h | h
    · have hne : ¬ (y i = w + 1) := by omega
      rw [if_neg hne, h]
      first
      | (field_simp; ring)
      | field_simp
    · rw [if_pos h, h]
      push_cast
      first
      | (field_simp; ring)
      | field_simp
  have hnot : (Finset.univ.filter (fun i => ¬ y i = w + 1)).card = L - j := by
    have h := Finset.card_filter_add_card_filter_not (s := (Finset.univ : Finset (Fin L)))
      (fun i => y i = w + 1)
    rw [Finset.card_univ, Fintype.card_fin, ← hj] at h
    omega
  simp only [hterm]
  rw [Finset.sum_ite]
  simp only [Finset.sum_const, nsmul_eq_mul, hnot, ← hj]
  rw [Nat.cast_sub hjle]
  first
  | (field_simp; ring)
  | field_simp

end PrescribedMax
