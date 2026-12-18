import Mathlib

/-! Alternative proofs used in the textbook *Proofs You Can Run*. -/

namespace GateLean.Examples

open Nat

/-- De Morgan by hand: extensionality, then logic. -/
theorem compl_union_by_hand {α : Type*} (A B : Set α) : (A ∪ B)ᶜ = Aᶜ ∩ Bᶜ := by
  ext x
  simp only [Set.mem_compl_iff, Set.mem_union, Set.mem_inter_iff]
  exact not_or

/-- Composition of injections, by hand. -/
theorem injective_comp_by_hand {α β γ : Type*} {f : α → β} {g : β → γ}
    (hf : Function.Injective f) (hg : Function.Injective g) :
    Function.Injective (g ∘ f) := by
  intro x y hxy
  exact hf (hg hxy)

/-- Uniqueness of identity, the "rewrite in the goal" way. -/
theorem identity_unique_v2 {G : Type*} [Group G] (e : G) (he : ∀ g : G, e * g = g) : e = 1 := by
  calc e = e * 1 := (mul_one e).symm
    _ = 1 := he 1

/-- Euclid's own argument: a prime factor of n! + 1 must exceed n. -/
theorem euclid (n : ℕ) : ∃ p, n < p ∧ p.Prime := by
  have hne : n ! + 1 ≠ 1 := by
    have := Nat.factorial_pos n
    omega
  set p := Nat.minFac (n ! + 1) with hpdef
  have hp : p.Prime := Nat.minFac_prime hne
  refine ⟨p, ?_, hp⟩
  by_contra hle
  push Not at hle
  have h1 : p ∣ n ! := Nat.dvd_factorial hp.pos hle
  have h2 : p ∣ n ! + 1 := Nat.minFac_dvd _
  have h3 : p ∣ 1 := (Nat.dvd_add_right h1).mp h2
  exact hp.one_lt.ne' (Nat.dvd_one.mp h3)

/-- Pigeonhole, the same proof with `linarith` instead of `omega`. -/
theorem pigeonhole_linarith {α β : Type*} [Fintype α] [Fintype β]
    (h : Fintype.card β < Fintype.card α) (f : α → β) : ¬ Function.Injective f := by
  intro hf
  have := Fintype.card_le_of_injective f hf
  linarith

end GateLean.Examples
