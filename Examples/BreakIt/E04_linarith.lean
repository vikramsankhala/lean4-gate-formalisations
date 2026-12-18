import Mathlib
namespace BreakIt
example (a b ε : ℝ) (ha : |a| < ε / 2) (hb : |b| < ε / 2) : |a + b| < ε := by
  linarith
end BreakIt
