# Round 2 report

Branch `lean`. All `sorry` proved; `lean/ALLOW_SORRY` removed; strict CI check passed.

Commits (R2): "R2: prove all statements, add deficits_1024, remove ALLOW_SORRY"; "R2: fix selSum_ofFn"; "R2: fix W32_ker rewrite direction"; this report ([skip ci]).

CI runs (3 of 6 used):
- 49650131507: failure, 1m46s (one error, selSum_ofFn; all other files built first try)
- 49650578448: failure, 1m56s (one error, W32_ker rewrite direction)
- 49651078720: success, 2m43s (strict mode, no placeholders)

Remaining sorry: none.

Axioms (final log): all audited declarations use subsets of [propext, Classical.choice, Quot.sound]. reach_bit: [propext]. deficits_1024, deficits_1024_instance, deficits_1024_instance_428, deficits_32N, kernelSum_no_sign, combine_isMaximal, card_N, hit_residue, marked_unique_Lt/NZ: [propext, Classical.choice, Quot.sound]. frob_8_19 and frob_8_19': [propext, Quot.sound].

Statement changes: none to existing statements. Authorized addition: deficits_1024 (proved from deficits_32N 32 W32; both instances now derive from it). Helper lemmas added (Basic: cast_mulVec, dot_cast, map_cast_gram; others in Reflect, Bits, Cert, Theorems).

reach_bit probe: `set_option profiler true` removed; R1 timings were 3.15 / 3.04 / 3.65 / 3.24 s.
