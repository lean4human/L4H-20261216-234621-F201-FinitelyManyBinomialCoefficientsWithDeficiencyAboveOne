import Mathlib

def wishpool_target_prop : Prop :=
  Set.Finite {pair : ℕ × ℕ |
    let n := pair.1
    let k := pair.2
    let deficiency := ((Finset.range k).filter (fun i => n - i ∈ Nat.smoothNumbers (k + 1))).card
    2 * k ≤ n ∧
      (∀ p : ℕ, Nat.Prime p → p ∣ Nat.choose n k → k < p) ∧
      deficiency > 1}
