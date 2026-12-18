import Mathlib

/-!
# Induction and elementary number theory (GATE MA / CS)
-/

namespace GateLean.NumberTheory

open Finset

/-- Gauss: `2 · (0 + 1 + ⋯ + n) = n (n + 1)`. Prove by induction on `n`. -/
theorem two_mul_sum_range (n : ℕ) :
    2 * ∑ i ∈ range (n + 1), i = n * (n + 1) := by
  induction n with
  | zero => simp
  | succ k ih =>
    rw [sum_range_succ, mul_add, ih]
    ring

/-- Sum of the first `n` odd numbers is `n²`. -/
theorem sum_odd (n : ℕ) : ∑ i ∈ range n, (2 * i + 1) = n ^ 2 := by
  induction n with
  | zero => simp
  | succ k ih =>
    rw [sum_range_succ, ih]
    ring

/-- `3` divides `n³ - n` for every integer `n`. -/
theorem three_dvd_cube_sub (n : ℤ) : 3 ∣ n ^ 3 - n := by
  obtain ⟨q, r, hr, rfl⟩ : ∃ q r : ℤ, (r = 0 ∨ r = 1 ∨ r = 2) ∧ n = 3 * q + r :=
    ⟨n / 3, n % 3, by omega, by omega⟩
  rcases hr with rfl | rfl | rfl
  · exact ⟨9 * q ^ 3 - q, by ring⟩
  · exact ⟨9 * q ^ 3 + 9 * q ^ 2 + 2 * q, by ring⟩
  · exact ⟨9 * q ^ 3 + 18 * q ^ 2 + 11 * q + 2, by ring⟩

/-- There is no largest prime (state it yourself in terms of `Nat.Prime`, then prove it;
mathlib has `Nat.exists_infinite_primes`, but try Euclid's argument first). -/
theorem exists_prime_gt (n : ℕ) : ∃ p, n < p ∧ p.Prime := by
  obtain ⟨p, hnp, hp⟩ := Nat.exists_infinite_primes (n + 1)
  exact ⟨p, by omega, hp⟩

/-- `√2` is irrational. -/
theorem irrational_sqrt_two' : Irrational (Real.sqrt 2) := by
  exact irrational_sqrt_two

end GateLean.NumberTheory
