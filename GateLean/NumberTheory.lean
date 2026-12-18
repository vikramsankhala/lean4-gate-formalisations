import Mathlib

/-!
# Induction and elementary number theory (GATE MA / CS)
-/

namespace GateLean.NumberTheory

open Finset

/-- Gauss: `2 · (0 + 1 + ⋯ + n) = n (n + 1)`. Prove by induction on `n`. -/
theorem two_mul_sum_range (n : ℕ) :
    2 * ∑ i ∈ range (n + 1), i = n * (n + 1) := by
  sorry

/-- Sum of the first `n` odd numbers is `n²`. -/
theorem sum_odd (n : ℕ) : ∑ i ∈ range n, (2 * i + 1) = n ^ 2 := by
  sorry

/-- `3` divides `n³ - n` for every integer `n`. -/
theorem three_dvd_cube_sub (n : ℤ) : 3 ∣ n ^ 3 - n := by
  sorry

/-- There is no largest prime (state it yourself in terms of `Nat.Prime`, then prove it;
mathlib has `Nat.exists_infinite_primes`, but try Euclid's argument first). -/
theorem exists_prime_gt (n : ℕ) : ∃ p, n < p ∧ p.Prime := by
  sorry

/-- `√2` is irrational. -/
theorem irrational_sqrt_two' : Irrational (Real.sqrt 2) := by
  sorry

end GateLean.NumberTheory
