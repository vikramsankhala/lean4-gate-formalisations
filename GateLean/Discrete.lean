import Mathlib

/-!
# Discrete mathematics and combinatorics (GATE CS / DA)
-/

namespace GateLean.Discrete

open Finset

/-- Pigeonhole: a map from a finite set into a strictly smaller one is not injective. -/
theorem not_injective_of_card_lt {α β : Type*} [Fintype α] [Fintype β]
    (h : Fintype.card β < Fintype.card α) (f : α → β) : ¬ Function.Injective f := by
  intro hf
  have := Fintype.card_le_of_injective f hf
  omega

/-- The number of subsets of an `n`-element set is `2^n`. -/
theorem card_powerset' (s : Finset ℕ) : s.powerset.card = 2 ^ s.card := by
  exact Finset.card_powerset s

/-- Sum of a row of Pascal's triangle. -/
theorem sum_choose (n : ℕ) : ∑ k ∈ range (n + 1), n.choose k = 2 ^ n := by
  exact Nat.sum_range_choose n

/-- Handshake lemma: in a finite simple graph the sum of degrees is twice the number of edges. -/
theorem handshake {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    [DecidableRel G.Adj] : ∑ v, G.degree v = 2 * G.edgeFinset.card := by
  exact G.sum_degrees_eq_twice_card_edges

end GateLean.Discrete
