import Mathlib

/-!
# Project 3 (Number theory): sums of two squares mod 4
No integer of the form a² + b² leaves remainder 3 on division by 4.
-/

namespace GateLean.Projects

/-- Squares are 0 or 1 mod 4. -/
theorem sq_mod_four (a : ℤ) : a ^ 2 % 4 = 0 ∨ a ^ 2 % 4 = 1 := by
  sorry

/-- A sum of two squares is never 3 mod 4. -/
theorem sum_two_sq_mod_four (a b : ℤ) : (a ^ 2 + b ^ 2) % 4 ≠ 3 := by
  sorry

end GateLean.Projects
