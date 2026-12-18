import Mathlib

/-!
# Project 7 (Graphs): edges of the complete graph
-/

namespace GateLean.Projects

/-- `Kₙ` has `n choose 2` edges. -/
theorem complete_graph_edges (n : ℕ) :
    (⊤ : SimpleGraph (Fin n)).edgeFinset.card = n.choose 2 := by
  sorry

/-- Every vertex of `Kₙ` has degree `n - 1`. -/
theorem complete_graph_degree (n : ℕ) (v : Fin n) :
    (⊤ : SimpleGraph (Fin n)).degree v = n - 1 := by
  sorry

end GateLean.Projects
