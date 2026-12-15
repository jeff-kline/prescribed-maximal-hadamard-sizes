import PrescribedMax.Basic

/-!
# S3, S4: cosets in `F₂²` and the sets `N_j` (Lemma 7 and Section 3)
-/

namespace PrescribedMax

theorem cosets_meet_once (a b x y : ZMod 2 × ZMod 2) (hx : x ≠ 0) (hy : y ≠ 0) (hxy : x ≠ y) :
    (({a, a + x} : Finset (ZMod 2 × ZMod 2)) ∩ {b, b + y}).card = 1 := by
  revert a b x y
  decide +kernel

/-- `N r g j`: indices `i < g`, `i ≠ j`, whose highest bit differing from `j` is set in `r`. -/
def N (r g j : ℕ) : Finset ℕ :=
  (Finset.range g).filter (fun i => i ≠ j ∧ r.testBit (Nat.log2 (i ^^^ j)))

/-! ### Bit helpers -/

theorem log2_eq_of_bounds (x b : ℕ) (h1 : 2 ^ b ≤ x) (h2 : x < 2 ^ (b + 1)) :
    Nat.log2 x = b := by
  have hpos : 0 < 2 ^ b := by positivity
  have hx : x ≠ 0 := by omega
  exact (Nat.log2_eq_iff hx).2 ⟨h1, h2⟩

theorem log2_xor_small (m s b : ℕ) (hm1 : 2 ^ b ≤ m) (hm2 : m < 2 ^ (b + 1)) (hs : s < 2 ^ b) :
    Nat.log2 (m ^^^ s) = b := by
  have hs' : s < 2 ^ (b + 1) :=
    lt_of_lt_of_le hs (Nat.pow_le_pow_right (by norm_num) (Nat.le_succ b))
  have hlt : m ^^^ s < 2 ^ (b + 1) := Nat.xor_lt_two_pow hm2 hs'
  have hbit : (m ^^^ s).testBit b = true := by
    simp [Nat.testBit_xor, Nat.testBit_of_two_pow_le_and_two_pow_add_one_gt hm1 hm2,
      Nat.testBit_lt_two_pow hs]
  exact log2_eq_of_bounds _ b (Nat.ge_two_pow_of_testBit hbit) hlt

theorem log2_xor_small' (i s c : ℕ) (hi : 2 ^ c ≤ i) (hs : s < 2 ^ c) :
    Nat.log2 (i ^^^ s) = Nat.log2 i := by
  have hpos : 0 < 2 ^ c := by positivity
  have hi0 : i ≠ 0 := by omega
  have hc : c ≤ Nat.log2 i := (Nat.le_log2 hi0).2 hi
  exact log2_xor_small i s (Nat.log2 i) (Nat.log2_self_le hi0)
    ((Nat.log2_lt hi0).1 (Nat.lt_succ_self _))
    (lt_of_lt_of_le hs (Nat.pow_le_pow_right (by norm_num) hc))

theorem xor_cancel (a j : ℕ) : (a ^^^ j) ^^^ j = a := by
  rw [Nat.xor_assoc, Nat.xor_self, Nat.xor_zero]

theorem eq_of_xor_eq_zero (a j : ℕ) (h : a ^^^ j = 0) : a = j := by
  have h2 := xor_cancel a j
  rw [h, Nat.zero_xor] at h2
  exact h2.symm

/-! ### The cardinality of `N` -/

/-- The set of nonzero `m < 2^k` whose highest set bit is a set bit of `r`. -/
def MM (k r : ℕ) : Finset ℕ :=
  (Finset.range (2 ^ k)).filter (fun m => m ≠ 0 ∧ r.testBit (Nat.log2 m))

theorem MM_add (k s : ℕ) : MM k (2 ^ k + s) = MM k s := by
  unfold MM
  apply Finset.filter_congr
  intro m hm
  rw [Finset.mem_range] at hm
  constructor
  · rintro ⟨h0, h⟩
    refine ⟨h0, ?_⟩
    have hl : Nat.log2 m < k := (Nat.log2_lt h0).2 hm
    rwa [Nat.testBit_two_pow_add_gt hl] at h
  · rintro ⟨h0, h⟩
    refine ⟨h0, ?_⟩
    have hl : Nat.log2 m < k := (Nat.log2_lt h0).2 hm
    rwa [Nat.testBit_two_pow_add_gt hl]

theorem card_MM (k : ℕ) : ∀ r, r < 2 ^ k → (MM k r).card = r := by
  induction k with
  | zero =>
    intro r hr
    have : r = 0 := by simpa using hr
    subst this
    simp [MM]
  | succ k ih =>
    intro r hr
    have hp : 2 ^ (k + 1) = 2 * 2 ^ k := by ring
    have hpos : 0 < 2 ^ k := by positivity
    by_cases hb : r.testBit k = true
    · have hge : 2 ^ k ≤ r := Nat.ge_two_pow_of_testBit hb
      obtain ⟨s, hs⟩ : ∃ s, r = 2 ^ k + s := ⟨r - 2 ^ k, by omega⟩
      subst hs
      have hslt : s < 2 ^ k := by omega
      have hsplit : MM (k + 1) (2 ^ k + s) =
          MM k (2 ^ k + s) ∪ Finset.Ico (2 ^ k) (2 ^ (k + 1)) := by
        ext m
        simp only [MM, Finset.mem_filter, Finset.mem_range, Finset.mem_union, Finset.mem_Ico]
        constructor
        · rintro ⟨h1, h2, h3⟩
          by_cases hm : m < 2 ^ k
          · exact Or.inl ⟨hm, h2, h3⟩
          · exact Or.inr ⟨by omega, h1⟩
        · rintro (⟨h1, h2, h3⟩ | ⟨h1, h2⟩)
          · exact ⟨by omega, h2, h3⟩
          · have hm0 : m ≠ 0 := by omega
            refine ⟨h2, hm0, ?_⟩
            rw [log2_eq_of_bounds m k h1 h2]
            exact hb
      have hdisj : Disjoint (MM k (2 ^ k + s)) (Finset.Ico (2 ^ k) (2 ^ (k + 1))) := by
        rw [Finset.disjoint_left]
        intro m hm1 hm2
        simp only [MM, Finset.mem_filter, Finset.mem_range] at hm1
        simp only [Finset.mem_Ico] at hm2
        obtain ⟨h1, _⟩ := hm1
        obtain ⟨h3, _⟩ := hm2
        omega
      have hcard : (MM k (2 ^ k + s)).card = s := by
        rw [MM_add]
        exact ih s hslt
      rw [hsplit, Finset.card_union_of_disjoint hdisj, Nat.card_Ico, hcard]
      omega
    · have hrk : r < 2 ^ k := by
        by_contra hcon
        push_neg at hcon
        exact hb (Nat.testBit_of_two_pow_le_and_two_pow_add_one_gt hcon hr)
      have hsplit : MM (k + 1) r = MM k r := by
        ext m
        simp only [MM, Finset.mem_filter, Finset.mem_range]
        constructor
        · rintro ⟨h1, h2, h3⟩
          refine ⟨?_, h2, h3⟩
          by_contra hm
          push_neg at hm
          have hl : Nat.log2 m = k := log2_eq_of_bounds m k hm h1
          rw [hl] at h3
          exact hb h3
        · rintro ⟨h1, h2, h3⟩
          exact ⟨by omega, h2, h3⟩
      rw [hsplit]
      exact ih r hrk

theorem card_N (k r j : ℕ) (hr : r < 2 ^ k) (hj : j < 2 ^ k) : (N r (2 ^ k) j).card = r := by
  refine Eq.trans ?_ (card_MM k r hr)
  apply Finset.card_nbij' (fun i => i ^^^ j) (fun m => m ^^^ j)
  · intro i hi
    simp only [Finset.mem_coe, N, MM, Finset.mem_filter, Finset.mem_range] at hi ⊢
    obtain ⟨h1, h2, h3⟩ := hi
    refine ⟨Nat.xor_lt_two_pow h1 hj, ?_, h3⟩
    intro h0
    exact h2 (eq_of_xor_eq_zero i j h0)
  · intro m hm
    simp only [Finset.mem_coe, N, MM, Finset.mem_filter, Finset.mem_range] at hm ⊢
    obtain ⟨h1, h2, h3⟩ := hm
    refine ⟨Nat.xor_lt_two_pow h1 hj, ?_, ?_⟩
    · intro h0
      apply h2
      have := xor_cancel m j
      rw [h0, Nat.xor_self] at this
      exact this.symm
    · rw [xor_cancel]
      exact h3
  · intro i _
    exact xor_cancel i j
  · intro m _
    exact xor_cancel m j

theorem symmDiff_N01 (k r : ℕ) (hk : 1 ≤ k) (hr : r % 2 = 1) :
    symmDiff (N r (2 ^ k) 0) (N r (2 ^ k) 1) = {0, 1} := by
  have h2k : 2 ≤ 2 ^ k := by
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk
  have hpos : 0 < 2 ^ k := by omega
  have hk1 : 1 < 2 ^ k := by omega
  have hb0 : r.testBit 0 = true := by simp [Nat.testBit_zero, hr]
  have e1 : Nat.log2 1 = 0 := by decide +kernel
  ext i
  simp only [Finset.mem_symmDiff, N, Finset.mem_filter, Finset.mem_range, Finset.mem_insert,
    Finset.mem_singleton, Nat.xor_zero]
  by_cases hi : 2 ≤ i
  · have e : Nat.log2 (i ^^^ 1) = Nat.log2 i :=
      log2_xor_small' i 1 1 (by simpa using hi) (by norm_num)
    rw [e]
    have h0 : i ≠ 0 := by omega
    have h1 : i ≠ 1 := by omega
    simp [h0, h1]
  · have hi01 : i = 0 ∨ i = 1 := by omega
    rcases hi01 with rfl | rfl
    · simp [hb0, hpos, hk1, e1, h2k]
    · simp [hb0, hpos, hk1, e1, h2k]

theorem symmDiff_N02 (k r : ℕ) (hk : 2 ≤ k) (hr : r % 2 = 1) :
    symmDiff (N r (2 ^ k) 0) (N r (2 ^ k) 2) = if r.testBit 1 then {0, 2} else {1, 3} := by
  have h4 : 4 ≤ 2 ^ k := by
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk
  have hk0 : 0 < 2 ^ k := by omega
  have hk1 : 1 < 2 ^ k := by omega
  have hk2 : 2 < 2 ^ k := by omega
  have hk3 : 3 < 2 ^ k := by omega
  have hb0 : r.testBit 0 = true := by simp [Nat.testBit_zero, hr]
  have e1 : Nat.log2 1 = 0 := by decide +kernel
  have e2 : Nat.log2 2 = 1 := by decide +kernel
  have e3 : Nat.log2 3 = 1 := by decide +kernel
  have x02 : (0 : ℕ) ^^^ 2 = 2 := by decide +kernel
  have x12 : (1 : ℕ) ^^^ 2 = 3 := by decide +kernel
  have x32 : (3 : ℕ) ^^^ 2 = 1 := by decide +kernel
  have hlarge : ∀ i, 4 ≤ i → Nat.log2 (i ^^^ 2) = Nat.log2 i := fun i hi =>
    log2_xor_small' i 2 2 (by simpa using hi) (by norm_num)
  have main : ∀ i, 4 ≤ i → (i ∈ symmDiff (N r (2 ^ k) 0) (N r (2 ^ k) 2) ↔ False) := by
    intro i hi
    simp only [Finset.mem_symmDiff, N, Finset.mem_filter, Finset.mem_range, Nat.xor_zero]
    rw [hlarge i hi]
    have h0 : i ≠ 0 := by omega
    have h2 : i ≠ 2 := by omega
    simp [h0, h2]
  by_cases hb : r.testBit 1 = true
  · rw [if_pos hb]
    ext i
    by_cases hi : 4 ≤ i
    · rw [main i hi]
      simp only [Finset.mem_insert, Finset.mem_singleton]
      exact ⟨fun h => h.elim, fun h => by omega⟩
    · have hi4 : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
      simp only [Finset.mem_symmDiff, N, Finset.mem_filter, Finset.mem_range, Finset.mem_insert,
        Finset.mem_singleton, Nat.xor_zero]
      rcases hi4 with rfl | rfl | rfl | rfl <;>
        simp [hb, hb0, hk0, hk1, hk2, hk3, e1, e2, e3, x02, x12, x32]
  · rw [if_neg hb]
    ext i
    by_cases hi : 4 ≤ i
    · rw [main i hi]
      simp only [Finset.mem_insert, Finset.mem_singleton]
      exact ⟨fun h => h.elim, fun h => by omega⟩
    · have hi4 : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
      simp only [Finset.mem_symmDiff, N, Finset.mem_filter, Finset.mem_range, Finset.mem_insert,
        Finset.mem_singleton, Nat.xor_zero]
      rcases hi4 with rfl | rfl | rfl | rfl <;>
        simp [hb, hb0, hk0, hk1, hk2, hk3, e1, e2, e3, x02, x12, x32]

theorem jstar_mem (k r : ℕ) (hk : 2 ≤ k) (hr : r % 2 = 1) :
    let js : ℕ := if r.testBit 1 then 0 else 1
    js ∈ N r (2 ^ k) (js ^^^ 1) := by
  intro js
  have h4 : 4 ≤ 2 ^ k := by
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk
  have hk0 : 0 < 2 ^ k := by omega
  have hk1 : 1 < 2 ^ k := by omega
  have hb0 : r.testBit 0 = true := by simp [Nat.testBit_zero, hr]
  have e1 : Nat.log2 1 = 0 := by decide +kernel
  by_cases hb : r.testBit 1 = true
  · have hjs : js = 0 := by
      show (if r.testBit 1 then 0 else 1) = 0
      simp [hb]
    rw [hjs]
    simp [N, hb0, hk0, e1]
  · have hjs : js = 1 := by
      show (if r.testBit 1 then 0 else 1) = 1
      simp [hb]
    rw [hjs]
    simp [N, hb0, hk1, e1]

end PrescribedMax
