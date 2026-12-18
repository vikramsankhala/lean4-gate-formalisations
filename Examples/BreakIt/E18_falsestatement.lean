import Mathlib
namespace BreakIt
theorem wrong_gauss (n : ℕ) : 2 * ∑ i ∈ Finset.range n, i = n * (n + 1) := by
  induction n with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ, mul_add, ih]
    ring
end BreakIt
