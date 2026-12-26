import Mathlib.Data.Nat.PrimeFin
import Mathlib.Data.Nat.Dist
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

def edgeRad (u v : ℕ) : ℕ := ∏ p ∈ (u * v).primeFactors, p

def radicalOption (a : ℕ → ℕ) (n x : ℕ) : Prop :=
  0 < x ∧ (∀ j : ℕ, 1 ≤ j → j < n → a j ≠ x) ∧
  1 < Nat.gcd x (a (n - 1)) ∧
  ∀ j : ℕ, 1 ≤ j → j + 1 < n → edgeRad x (a (n - 1)) ≠ edgeRad (a j) (a (j + 1))

def nearestRadicalPrefix (a : ℕ → ℕ) (N : ℕ) : Prop :=
  a 1 = 1 ∧ a 2 = 2 ∧
  ∀ n : ℕ, 3 ≤ n → n ≤ N →
    radicalOption a n (a n) ∧
    ∀ x : ℕ, radicalOption a n x →
      Nat.dist (a n) (a (n - 1)) < Nat.dist x (a (n - 1)) ∨
      (Nat.dist (a n) (a (n - 1)) = Nat.dist x (a (n - 1)) ∧ a n ≤ x)

def wishpool_target_prop : Prop :=
  ∃ n : ℕ, 10000000 < n ∧ ∃ a : ℕ → ℕ, nearestRadicalPrefix a n ∧ a n = n
