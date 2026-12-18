import Mathlib

/-!
# Project 5 (Linear algebra): trace and nilpotent matrices
-/

namespace GateLean.Projects

open Matrix

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- `tr(AB) = tr(BA)`. -/
theorem trace_mul_comm' (A B : Matrix n n ℝ) : (A * B).trace = (B * A).trace := by
  sorry

/-- The only eigenvalue of a matrix with `A² = 0` is `0`. -/
theorem eigenvalue_of_sq_eq_zero {A : Matrix n n ℝ} (hA : A * A = 0)
    {v : n → ℝ} (hv : v ≠ 0) {μ : ℝ} (h : A *ᵥ v = μ • v) : μ = 0 := by
  sorry

end GateLean.Projects
