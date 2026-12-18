import Mathlib

/-!
# Abstract algebra (GATE MA): groups
-/

namespace GateLean.Algebra

/-- A group in which every element squares to the identity is abelian. -/
theorem comm_of_sq_eq_one {G : Type*} [Group G] (h : ∀ g : G, g * g = 1) (a b : G) :
    a * b = b * a := by
  sorry

/-- The identity of a group is unique. -/
theorem identity_unique {G : Type*} [Group G] (e : G) (he : ∀ g : G, e * g = g) : e = 1 := by
  sorry

/-- The order of every element of a finite group divides the order of the group
(use Lagrange: `orderOf_dvd_card`). -/
theorem orderOf_dvd {G : Type*} [Group G] [Fintype G] (g : G) :
    orderOf g ∣ Fintype.card G := by
  sorry

end GateLean.Algebra
