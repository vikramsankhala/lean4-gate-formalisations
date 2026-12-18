import Mathlib

/-!
# Project 9 (Computer science): verifying a recursive program
-/

namespace GateLean.Projects

/-- A hand-written recursive sum over lists. -/
def mySum : List ℕ → ℕ
  | [] => 0
  | x :: xs => x + mySum xs

example : mySum [1, 2, 3] = 6 := rfl

/-- `mySum` respects concatenation. -/
theorem mySum_append (l₁ l₂ : List ℕ) : mySum (l₁ ++ l₂) = mySum l₁ + mySum l₂ := by
  sorry

/-- `mySum` agrees with the library's `List.sum`. -/
theorem mySum_eq_sum (l : List ℕ) : mySum l = l.sum := by
  sorry

/-- Reversing a list does not change its sum. -/
theorem mySum_reverse (l : List ℕ) : mySum l.reverse = mySum l := by
  sorry

end GateLean.Projects
