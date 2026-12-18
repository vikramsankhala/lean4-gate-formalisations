import Mathlib
namespace BreakIt
example (G : Type*) [Group G] (a b : G) : a * b = a * b * 1 * 1 := by
  rw [mul_one, mul_one]
example (G : Type*) [Group G] (a b : G) : a * b = b * a := by
  rw [mul_one]
end BreakIt
