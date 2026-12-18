import Mathlib
namespace BreakIt
example (a b : ℝ) (h : a < b) : a < b + 1 := by
  calc a < b := h
    _ < b + 1 := by linarith
example (a b : ℝ) (h : a < b) : a < b + 1 := by
  calc a ≤ b := h
    _ < b + 1 := by linarith
end BreakIt
