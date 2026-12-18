import Mathlib

/-!
# Project 1 (Logic): Cantor's theorem
No function from a type onto its own power set is surjective.
See the book, Part IV, Project 1, for hints, options and suggestions.
-/

namespace GateLean.Projects

/-- Cantor: there is no surjection `α → Set α`. -/
theorem cantor {α : Type*} (f : α → Set α) : ¬ Function.Surjective f := by
  sorry

end GateLean.Projects
