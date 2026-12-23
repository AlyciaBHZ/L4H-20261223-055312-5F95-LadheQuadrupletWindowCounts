import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.Nat.Nth
import Mathlib.Data.Finset.Card

def quadStart (q : ℕ) : Prop :=
  Nat.Prime q ∧ Nat.Prime (q + 2) ∧ Nat.Prime (q + 6) ∧ Nat.Prime (q + 8)

open scoped Classical

noncomputable def quadWindow (p : ℕ) : Finset ℕ :=
  (Finset.range (2 * (p + 8))).filter (fun q => p + 8 < q ∧ quadStart q)

noncomputable def quadAt (n : ℕ) : ℕ := Nat.nth quadStart (n - 1)

noncomputable def windowCount (n : ℕ) : ℕ := (quadWindow (quadAt n)).card

def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 1 ≤ n → n ≤ 102950 →
    quadStart (quadAt n) ∧
    (windowCount n = 0 ↔ n ∈ [1, 2, 4]) ∧
    (windowCount n = 1 ↔ n ∈ [3, 5, 10, 11])) ∧
  (List.range 71).map (fun k => windowCount (k + 1)) =
    [0,0,1,0,1,2,3,2,2,1,1,5,9,8,7,7,7,6,5,4,4,3,5,6,10,13,13,15,14,14,14,
     13,13,12,11,13,14,14,15,15,15,14,15,20,22,26,26,25,26,31,32,31,36,35,
     38,39,44,43,43,43,44,44,43,44,45,46,46,47,46,47,46] ∧
  quadAt 3 = 101 ∧ quadAt 3 + 8 = 109 ∧ 2 * (quadAt 3 + 8) = 218 ∧
  quadWindow (quadAt 3) = {191}
