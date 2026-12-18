import Mathlib

/-!
# Linear algebra (GATE MA / DA / CS engineering mathematics)
-/

namespace GateLean.LinearAlgebra

open Matrix

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- If `A * B = 1` for square real matrices then `det A ≠ 0`. -/
theorem det_ne_zero_of_mul_eq_one {A B : Matrix n n ℝ} (h : A * B = 1) : A.det ≠ 0 := by
  sorry

/-- An idempotent matrix (`A² = A`) can only have eigenvalues `0` or `1`. -/
theorem eigenvalue_of_idempotent {A : Matrix n n ℝ} (hA : A * A = A)
    {v : n → ℝ} (hv : v ≠ 0) {μ : ℝ} (h : A *ᵥ v = μ • v) : μ = 0 ∨ μ = 1 := by
  sorry

/-- The kernel of a linear map is a subspace containing `0`; here: a linear map is injective
iff its kernel is trivial. -/
theorem injective_iff_ker_eq_bot {V W : Type*} [AddCommGroup V] [Module ℝ V]
    [AddCommGroup W] [Module ℝ W] (f : V →ₗ[ℝ] W) :
    Function.Injective f ↔ LinearMap.ker f = ⊥ := by
  sorry

/-- A concrete GATE-style computation: the determinant of a specific 3×3 matrix. -/
theorem det_example :
    (!![2, 0, 1; 1, 3, 2; 1, 1, 1] : Matrix (Fin 3) (Fin 3) ℚ).det = 0 := by
  sorry

end GateLean.LinearAlgebra
