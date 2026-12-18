import Mathlib

/-!
# Project 2 (Induction): Nicomachus' theorem
`1³ + 2³ + ⋯ + n³ = (1 + 2 + ⋯ + n)²`.
-/

namespace GateLean.Projects

open Finset

/-- Step 1: the closed form, multiplied by 4 to stay inside ℕ. -/
theorem four_mul_sum_cubes (n : ℕ) :
    4 * ∑ i ∈ range (n + 1), i ^ 3 = (n * (n + 1)) ^ 2 := by
  sorry

/-- Step 2: Nicomachus. -/
theorem sum_cubes_eq_sq_sum (n : ℕ) :
    ∑ i ∈ range (n + 1), i ^ 3 = (∑ i ∈ range (n + 1), i) ^ 2 := by
  sorry

end GateLean.Projects
