import Mathlib

/-!
# Project 4 (Real analysis): the squeeze theorem and bounded sequences
Uses the hand-written `ConvergesTo` from `GateLean/RealAnalysis.lean`.
-/

namespace GateLean.Projects

/-- Same definition as in `GateLean.RealAnalysis`. -/
def ConvergesTo (a : ℕ → ℝ) (L : ℝ) : Prop :=
  ∀ ε > 0, ∃ N : ℕ, ∀ n ≥ N, |a n - L| < ε

/-- Squeeze (sandwich) theorem. -/
theorem squeeze {a b c : ℕ → ℝ} {L : ℝ} (ha : ConvergesTo a L) (hc : ConvergesTo c L)
    (hab : ∀ n, a n ≤ b n) (hbc : ∀ n, b n ≤ c n) : ConvergesTo b L := by
  sorry

/-- A convergent sequence is bounded. -/
theorem bounded_of_convergesTo {a : ℕ → ℝ} {L : ℝ} (ha : ConvergesTo a L) :
    ∃ B, ∀ n, |a n| ≤ B := by
  sorry

/-- Constant multiples. -/
theorem convergesTo_const_mul {a : ℕ → ℝ} {L : ℝ} (c : ℝ) (ha : ConvergesTo a L) :
    ConvergesTo (fun n => c * a n) (c * L) := by
  sorry

end GateLean.Projects
