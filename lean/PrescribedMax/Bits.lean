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

theorem card_N (k r j : ℕ) (hr : r < 2 ^ k) (hj : j < 2 ^ k) : (N r (2 ^ k) j).card = r := by
  sorry

theorem symmDiff_N01 (k r : ℕ) (hk : 1 ≤ k) (hr : r % 2 = 1) :
    symmDiff (N r (2 ^ k) 0) (N r (2 ^ k) 1) = {0, 1} := by
  sorry

theorem symmDiff_N02 (k r : ℕ) (hk : 2 ≤ k) (hr : r % 2 = 1) :
    symmDiff (N r (2 ^ k) 0) (N r (2 ^ k) 2) = if r.testBit 1 then {0, 2} else {1, 3} := by
  sorry

theorem jstar_mem (k r : ℕ) (hk : 2 ≤ k) (hr : r % 2 = 1) :
    let js : ℕ := if r.testBit 1 then 0 else 1
    js ∈ N r (2 ^ k) (js ^^^ 1) := by
  sorry

end PrescribedMax
