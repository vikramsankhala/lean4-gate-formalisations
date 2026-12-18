import Mathlib

/-!
# Project 8 (Statistics flavour): a counting Markov inequality
For non-negative data `x₁, …, xₘ` and a threshold `t`,
`t · #{i : t ≤ xᵢ} ≤ ∑ xᵢ`. Dividing by `m` gives Markov's inequality for the
empirical distribution.
-/

namespace GateLean.Projects

open Finset

theorem markov_count {ι : Type*} (s : Finset ι) (x : ι → ℝ) (hx : ∀ i ∈ s, 0 ≤ x i) (t : ℝ) :
    t * (s.filter (fun i => t ≤ x i)).card ≤ ∑ i ∈ s, x i := by
  sorry

end GateLean.Projects
