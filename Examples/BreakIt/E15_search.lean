import Mathlib
namespace BreakIt
example {α : Type*} (A B : Set α) : (A ∪ B)ᶜ = Aᶜ ∩ Bᶜ := by
  exact?
example (n : ℕ) : ∑ k ∈ Finset.range (n + 1), n.choose k = 2 ^ n := by
  exact?
example (a b : ℕ) (h : a ≤ b) : a < b + 1 := by
  apply?
example (s : Finset ℕ) : s.powerset.card = 2 ^ s.card := by
  simp?
end BreakIt
