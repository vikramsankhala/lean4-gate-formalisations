import Mathlib

/-!
# Project 10 (Capstone): the Cauchy–Schwarz inequality for finite sums
`(∑ aᵢ bᵢ)² ≤ (∑ aᵢ²)(∑ bᵢ²)`. Used in GATE DA/ST for correlation bounds.
-/

namespace GateLean.Projects

open Finset

theorem cauchy_schwarz {ι : Type*} (s : Finset ι) (a b : ι → ℝ) :
    (∑ i ∈ s, a i * b i) ^ 2 ≤ (∑ i ∈ s, a i ^ 2) * (∑ i ∈ s, b i ^ 2) := by
  sorry

/-- Corollary: `(a₁ + ⋯ + aₙ)² ≤ n (a₁² + ⋯ + aₙ²)`. -/
theorem sq_sum_le_card_mul_sum_sq {ι : Type*} (s : Finset ι) (a : ι → ℝ) :
    (∑ i ∈ s, a i) ^ 2 ≤ s.card * ∑ i ∈ s, a i ^ 2 := by
  sorry

end GateLean.Projects
