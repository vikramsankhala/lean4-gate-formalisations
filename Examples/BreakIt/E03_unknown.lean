import Mathlib
namespace BreakIt
theorem compl_union_eq {α : Type*} (A B : Set α) : (A ∪ B)ᶜ = Aᶜ ∩ Bᶜ := by
  exact Set.compl_unoin A B
end BreakIt
