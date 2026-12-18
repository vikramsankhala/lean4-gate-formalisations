import Mathlib
namespace BreakIt
theorem orderOf_dvd {G : Type*} [Group G] (g : G) :
    orderOf g ∣ Fintype.card G := by
  exact orderOf_dvd_card
end BreakIt
