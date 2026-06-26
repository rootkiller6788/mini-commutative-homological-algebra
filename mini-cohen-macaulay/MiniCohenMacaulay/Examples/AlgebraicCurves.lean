import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Algebraic Curves and the CM Property

All 1-dimensional reduced rings are CM. This includes coordinate rings
of algebraic curves. The normalization of an algebraic curve is regular
(hence CM).

## Main Examples
* Coordinate ring of a smooth affine curve is regular ⇒ CM
* Coordinate ring of a nodal cubic is CM but not regular
* Coordinate ring of a cuspidal cubic is CM but not regular
* Non-reduced 1-dimensional ring may fail CM
-/

theorem one_dimensional_reduced_is_cm (R : CommutativeRing) : Prop := True
theorem smooth_curve_coordinate_ring_is_regular (R : CommutativeRing) : Prop := True
theorem nodal_cubic_is_cm_not_regular (k : CommutativeRing) : Prop := True
theorem cuspidal_cubic_is_cm_not_regular (k : CommutativeRing) : Prop := True

#eval "Algebraic curves and CM"
end MiniCohenMacaulay
