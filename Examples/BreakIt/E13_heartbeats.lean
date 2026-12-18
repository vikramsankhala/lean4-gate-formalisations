import Mathlib
namespace BreakIt
set_option maxHeartbeats 200 in
theorem det_example :
    (!![2, 0, 1; 1, 3, 2; 1, 1, 1] : Matrix (Fin 3) (Fin 3) ℚ).det = 0 := by
  norm_num [Matrix.det_fin_three]
end BreakIt
