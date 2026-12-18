import Mathlib
namespace BreakIt
example (n p : ℕ) (h : ¬ n < p) : p ≤ n := by
  push_neg at h
  exact h
example (n p : ℕ) (h : ¬ n < p) : p ≤ n := by
  push Not at h
  exact h
end BreakIt
