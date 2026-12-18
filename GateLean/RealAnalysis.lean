import Mathlib

/-!
# Real analysis (GATE MA): sequences, limits, continuity
-/

namespace GateLean.RealAnalysis

open Filter Topology

/-- Epsilon–N definition of convergence, unfolded by hand. -/
def ConvergesTo (a : ℕ → ℝ) (L : ℝ) : Prop :=
  ∀ ε > 0, ∃ N : ℕ, ∀ n ≥ N, |a n - L| < ε

/-- `1 / (n + 1) → 0` using the hand-written definition (no `Tendsto`). -/
theorem one_div_succ_converges : ConvergesTo (fun n : ℕ => 1 / ((n : ℝ) + 1)) 0 := by
  intro ε hε
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
  refine ⟨N, fun n hn => ?_⟩
  have hn' : (N : ℝ) ≤ n := by exact_mod_cast hn
  have hpos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have h1 : 1 / ε < (n : ℝ) + 1 := by linarith
  rw [div_lt_iff₀ hε] at h1
  rw [sub_zero, abs_of_pos (by positivity), div_lt_iff₀ hpos]
  linarith

/-- Limits are unique. -/
theorem convergesTo_unique {a : ℕ → ℝ} {L M : ℝ}
    (hL : ConvergesTo a L) (hM : ConvergesTo a M) : L = M := by
  by_contra hne
  have hpos : 0 < |L - M| := abs_pos.mpr (sub_ne_zero.mpr hne)
  obtain ⟨N₁, h₁⟩ := hL (|L - M| / 2) (by positivity)
  obtain ⟨N₂, h₂⟩ := hM (|L - M| / 2) (by positivity)
  have a1 := h₁ (max N₁ N₂) (le_max_left _ _)
  have a2 := h₂ (max N₁ N₂) (le_max_right _ _)
  have tri := abs_sub_le L (a (max N₁ N₂)) M
  rw [abs_sub_comm L (a (max N₁ N₂))] at tri
  linarith

/-- Sum of convergent sequences. -/
theorem convergesTo_add {a b : ℕ → ℝ} {L M : ℝ}
    (ha : ConvergesTo a L) (hb : ConvergesTo b M) :
    ConvergesTo (fun n => a n + b n) (L + M) := by
  intro ε hε
  obtain ⟨N₁, h₁⟩ := ha (ε / 2) (by linarith)
  obtain ⟨N₂, h₂⟩ := hb (ε / 2) (by linarith)
  refine ⟨max N₁ N₂, fun n hn => ?_⟩
  have e1 := h₁ n (le_of_max_le_left hn)
  have e2 := h₂ n (le_of_max_le_right hn)
  calc |a n + b n - (L + M)| = |(a n - L) + (b n - M)| := by congr 1; ring
    _ ≤ |a n - L| + |b n - M| := abs_add_le _ _
    _ < ε := by linarith

/-- Bridge to mathlib: your definition agrees with `Tendsto … atTop (𝓝 L)`. -/
theorem convergesTo_iff_tendsto (a : ℕ → ℝ) (L : ℝ) :
    ConvergesTo a L ↔ Tendsto a atTop (𝓝 L) := by
  unfold ConvergesTo
  rw [Metric.tendsto_atTop]
  simp only [Real.dist_eq]

/-- `x ↦ x²` is continuous at every point, proved from the ε–δ definition. -/
theorem sq_continuousAt_epsDelta (x₀ : ℝ) :
    ∀ ε > 0, ∃ δ > 0, ∀ x : ℝ, |x - x₀| < δ → |x ^ 2 - x₀ ^ 2| < ε := by
  intro ε hε
  have hpos : 0 < 2 * |x₀| + 1 := by positivity
  refine ⟨min 1 (ε / (2 * |x₀| + 1)), lt_min one_pos (div_pos hε hpos), fun x hx => ?_⟩
  have h1 : |x - x₀| < 1 := lt_of_lt_of_le hx (min_le_left _ _)
  have h2 : |x - x₀| < ε / (2 * |x₀| + 1) := lt_of_lt_of_le hx (min_le_right _ _)
  have hsum : |x + x₀| ≤ 2 * |x₀| + 1 := by
    calc |x + x₀| = |(x - x₀) + 2 * x₀| := by congr 1; ring
      _ ≤ |x - x₀| + |2 * x₀| := abs_add_le _ _
      _ = |x - x₀| + 2 * |x₀| := by rw [abs_mul, abs_two]
      _ ≤ 2 * |x₀| + 1 := by linarith
  have hfac : x ^ 2 - x₀ ^ 2 = (x - x₀) * (x + x₀) := by ring
  rw [hfac, abs_mul]
  calc |x - x₀| * |x + x₀| ≤ |x - x₀| * (2 * |x₀| + 1) :=
        mul_le_mul_of_nonneg_left hsum (abs_nonneg _)
    _ < ε / (2 * |x₀| + 1) * (2 * |x₀| + 1) := mul_lt_mul_of_pos_right h2 hpos
    _ = ε := div_mul_cancel₀ ε hpos.ne'

end GateLean.RealAnalysis
