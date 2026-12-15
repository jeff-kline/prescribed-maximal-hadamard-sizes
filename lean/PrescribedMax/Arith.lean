import PrescribedMax.Basic

/-!
# S5, S6: the Frobenius step for `(8, 19)` and hitting the residue (Lemma 14, Prop 10)
-/

namespace PrescribedMax

theorem frob_8_19 (N d : ℕ) (h1 : 126 ≤ d) (h2 : d + 180 ≤ 19 * N) :
    ∃ a b : ℕ, 8 * a + 19 * b = d ∧ a + b ≤ N := by
  refine ⟨(12 * d) % 19, (d - 8 * ((12 * d) % 19)) / 19, ?_, ?_⟩ <;> omega

theorem frob_8_19' (e : ℕ) (h : 126 ≤ e) :
    ∃ a b : ℕ, 8 * a + 19 * b = e ∧ 8 * (a + b) ≤ e := by
  refine ⟨(12 * e) % 19, (e - 8 * ((12 * e) % 19)) / 19, ?_, ?_⟩ <;> omega

theorem hit_residue (μ ω J R : ℕ) (hμ : 0 < μ) (hcop : Nat.Coprime μ ω) (hJ : Odd J)
    (hR : 3 * J + 4 * μ * (μ + ω) ≤ R) :
    ∃ x y z : ℕ, z < 4 ∧ 4 * μ * x + 4 * (μ + ω) * y + J * z = R ∧
      4 * μ * (x + y + z) ≤ R + 4 * μ * (μ + 3) := by
  -- the residue of `z * J` modulo 4
  obtain ⟨z, hz4, hzJ⟩ : ∃ z : ℕ, z < 4 ∧ (z * J) % 4 = R % 4 := by
    have hJ4 : J % 4 = 1 ∨ J % 4 = 3 := by
      obtain ⟨t, ht⟩ := hJ
      omega
    have hR4 : R % 4 = 0 ∨ R % 4 = 1 ∨ R % 4 = 2 ∨ R % 4 = 3 := by omega
    rcases hJ4 with h | h <;> rcases hR4 with h' | h' | h' | h'
    · exact ⟨0, by norm_num, by omega⟩
    · exact ⟨1, by norm_num, by omega⟩
    · exact ⟨2, by norm_num, by omega⟩
    · exact ⟨3, by norm_num, by omega⟩
    · exact ⟨0, by norm_num, by omega⟩
    · exact ⟨3, by norm_num, by omega⟩
    · exact ⟨2, by norm_num, by omega⟩
    · exact ⟨1, by norm_num, by omega⟩
  obtain ⟨w, hw⟩ : ∃ w, w = z * J := ⟨_, rfl⟩
  rw [← hw] at hzJ
  have hwle : w ≤ 3 * J := by
    rw [hw]
    exact Nat.mul_le_mul_right J (by omega)
  obtain ⟨Q, hQ⟩ : ∃ Q, Q = μ * (μ + ω) := ⟨_, rfl⟩
  have hR' : 4 * μ * (μ + ω) = 4 * Q := by
    rw [hQ]
    ring
  obtain ⟨T, hT⟩ : ∃ T, 4 * T = R - w := ⟨(R - w) / 4, by omega⟩
  have hT' : 4 * T + w = R := by omega
  have hTQ : Q ≤ T := by omega
  -- solve `y * (μ + ω) ≡ T (mod μ)` with `y < μ`
  have hco : Nat.Coprime (μ + ω) μ := Nat.coprime_self_add_left.2 hcop.symm
  obtain ⟨y, hy, hmod⟩ := Nat.exists_mul_mod_eq_of_coprime T hco hμ.ne'
  obtain ⟨Y, hY⟩ : ∃ Y, Y = (μ + ω) * y := ⟨_, rfl⟩
  rw [← hY] at hmod
  have hYQ : Y ≤ Q := by
    rw [hY, hQ, Nat.mul_comm μ]
    exact Nat.mul_le_mul_left _ hy.le
  have hYT : Y ≤ T := le_trans hYQ hTQ
  have hdiv : μ ∣ T - Y := Nat.dvd_of_mod_eq_zero (Nat.sub_mod_eq_zero_of_mod_eq hmod.symm)
  obtain ⟨x, hx⟩ := hdiv
  obtain ⟨X, hX⟩ : ∃ X, X = μ * x := ⟨_, rfl⟩
  rw [← hX] at hx
  have hXY : X + Y = T := by omega
  refine ⟨x, y, z, hz4, ?_, ?_⟩
  · have e1 : 4 * μ * x = 4 * X := by
      rw [hX]
      ring
    have e2 : 4 * (μ + ω) * y = 4 * Y := by
      rw [hY]
      ring
    have e3 : J * z = w := by
      rw [hw]
      ring
    rw [e1, e2, e3]
    omega
  · have hY' : Y = μ * y + ω * y := by
      rw [hY]
      ring
    have hz3 : μ * z ≤ μ * 3 := Nat.mul_le_mul_left μ (by omega)
    have e : 4 * μ * (x + y + z) = 4 * X + 4 * (μ * y) + 4 * (μ * z) := by
      rw [hX]
      ring
    have e' : 4 * μ * (μ + 3) = 4 * (μ * μ) + 12 * μ := by ring
    rw [e, e']
    have h0 : 0 ≤ ω * y := Nat.zero_le _
    have h1 : 0 ≤ μ * μ := Nat.zero_le _
    nlinarith [hXY, hY', hz3, h0, h1, hT', Nat.zero_le w]

end PrescribedMax
