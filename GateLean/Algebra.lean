import Mathlib

/-!
# Abstract algebra (GATE MA): groups
-/

namespace GateLean.Algebra

/-- A group in which every element squares to the identity is abelian. -/
theorem comm_of_sq_eq_one {G : Type*} [Group G] (h : ∀ g : G, g * g = 1) (a b : G) :
    a * b = b * a := by
  have hinv : ∀ g : G, g⁻¹ = g := fun g => inv_eq_of_mul_eq_one_right (h g)
  calc a * b = (a * b)⁻¹ := (hinv _).symm
    _ = b⁻¹ * a⁻¹ := mul_inv_rev a b
    _ = b * a := by rw [hinv, hinv]

/-- The identity of a group is unique. -/
theorem identity_unique {G : Type*} [Group G] (e : G) (he : ∀ g : G, e * g = g) : e = 1 := by
  have h1 := he 1
  rwa [mul_one] at h1

/-- The order of every element of a finite group divides the order of the group
(use Lagrange: `orderOf_dvd_card`). -/
theorem orderOf_dvd {G : Type*} [Group G] [Fintype G] (g : G) :
    orderOf g ∣ Fintype.card G := by
  exact orderOf_dvd_card

end GateLean.Algebra
