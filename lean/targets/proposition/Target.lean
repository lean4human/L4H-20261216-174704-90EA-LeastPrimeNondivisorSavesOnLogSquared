import Mathlib

open scoped BigOperators

/-- Whether q is the least prime that does not divide the product from n + 1 to n + k. -/
def isLeastPrimeNondivisor (n k q : ℕ) : Prop :=
  let product : ℕ := ∏ i ∈ Finset.Icc 1 k, (n + i)
  Nat.Prime q ∧ ¬ (q ∣ product) ∧
    ∀ p : ℕ, Nat.Prime p → ¬ (p ∣ product) → q ≤ p

/-- A fixed positive saving in the logarithm-squared upper bound. -/
def wishpool_target_prop : Prop :=
  ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℕ, ∀ n : ℕ, N < n →
    let logN := Real.log (n : ℝ)
    ∃ q : ℕ, isLeastPrimeNondivisor n (Nat.floor logN) q ∧
      (q : ℝ) < (1 - ε) * logN ^ 2
