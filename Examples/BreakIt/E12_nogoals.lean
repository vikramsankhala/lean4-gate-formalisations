import Mathlib
namespace BreakIt
theorem contrapositive (p q : Prop) (h : p → q) : ¬q → ¬p := by
  intro hnq hp
  exact hnq (h hp)
  rfl
end BreakIt
