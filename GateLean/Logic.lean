import Mathlib

/-!
# Warm-up: logic and sets (GATE CS / DA discrete mathematics)
Replace every `sorry` with your own proof.
-/

namespace GateLean.Logic

/-- Contrapositive: `(p → q) → (¬q → ¬p)`. -/
theorem contrapositive (p q : Prop) (h : p → q) : ¬q → ¬p := by
  intro hnq hp
  exact hnq (h hp)

/-- De Morgan for sets: the complement of a union is the intersection of complements. -/
theorem compl_union_eq {α : Type*} (A B : Set α) : (A ∪ B)ᶜ = Aᶜ ∩ Bᶜ := by
  exact Set.compl_union A B

/-- The composition of two injective functions is injective. -/
theorem injective_comp {α β γ : Type*} {f : α → β} {g : β → γ}
    (hf : Function.Injective f) (hg : Function.Injective g) :
    Function.Injective (g ∘ f) := by
  exact hg.comp hf

/-- If `g ∘ f` is surjective then `g` is surjective. -/
theorem surjective_of_comp {α β γ : Type*} {f : α → β} {g : β → γ}
    (h : Function.Surjective (g ∘ f)) : Function.Surjective g := by
  intro c
  obtain ⟨a, ha⟩ := h c
  exact ⟨f a, ha⟩

end GateLean.Logic
