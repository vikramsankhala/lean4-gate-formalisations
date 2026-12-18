import Mathlib

/-!
# Project 6 (Groups): powers of conjugates
-/

namespace GateLean.Projects

/-- `(a b a⁻¹)ⁿ = a bⁿ a⁻¹`. -/
theorem conj_pow {G : Type*} [Group G] (a b : G) (n : ℕ) :
    (a * b * a⁻¹) ^ n = a * b ^ n * a⁻¹ := by
  sorry

/-- Inverses are unique. -/
theorem inv_unique {G : Type*} [Group G] {a b : G} (h : a * b = 1) : b = a⁻¹ := by
  sorry

end GateLean.Projects
