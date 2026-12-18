import Mathlib
namespace BreakIt
theorem not_injective_of_card_le {α β : Type*} [Fintype α] [Fintype β]
    (h : Fintype.card β ≤ Fintype.card α) (f : α → β) : ¬ Function.Injective f := by
  intro hf
  have := Fintype.card_le_of_injective f hf
  omega
end BreakIt
