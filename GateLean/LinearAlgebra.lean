import Mathlib

/-!
# Linear algebra (GATE MA / DA / CS engineering mathematics)
-/

namespace GateLean.LinearAlgebra

open Matrix

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- If `A * B = 1` for square real matrices then `det A ≠ 0`. -/
theorem det_ne_zero_of_mul_eq_one {A B : Matrix n n ℝ} (h : A * B = 1) : A.det ≠ 0 := by
  intro h0
  have hd := congrArg Matrix.det h
  rw [Matrix.det_mul, h0, zero_mul, Matrix.det_one] at hd
  exact zero_ne_one hd

/-- An idempotent matrix (`A² = A`) can only have eigenvalues `0` or `1`. -/
theorem eigenvalue_of_idempotent {A : Matrix n n ℝ} (hA : A * A = A)
    {v : n → ℝ} (hv : v ≠ 0) {μ : ℝ} (h : A *ᵥ v = μ • v) : μ = 0 ∨ μ = 1 := by
  have h2 : A *ᵥ (A *ᵥ v) = (μ * μ) • v := by
    rw [h, Matrix.mulVec_smul, h, smul_smul]
  have h3 : A *ᵥ (A *ᵥ v) = μ • v := by
    rw [Matrix.mulVec_mulVec, hA, h]
  have h4 : (μ * μ - μ) • v = 0 := by
    rw [sub_smul, ← h2, h3, sub_self]
  rcases smul_eq_zero.mp h4 with h5 | h5
  · have h6 : μ * (μ - 1) = 0 := by rw [mul_sub, mul_one]; exact h5
    rcases mul_eq_zero.mp h6 with h7 | h7
    · exact Or.inl h7
    · exact Or.inr (by linarith)
  · exact absurd h5 hv

/-- The kernel of a linear map is a subspace containing `0`; here: a linear map is injective
iff its kernel is trivial. -/
theorem injective_iff_ker_eq_bot {V W : Type*} [AddCommGroup V] [Module ℝ V]
    [AddCommGroup W] [Module ℝ W] (f : V →ₗ[ℝ] W) :
    Function.Injective f ↔ LinearMap.ker f = ⊥ := by
  exact LinearMap.ker_eq_bot.symm

/-- A concrete GATE-style computation: the determinant of a specific 3×3 matrix. -/
theorem det_example :
    (!![2, 0, 1; 1, 3, 2; 1, 1, 1] : Matrix (Fin 3) (Fin 3) ℚ).det = 0 := by
  norm_num [Matrix.det_fin_three]

end GateLean.LinearAlgebra
