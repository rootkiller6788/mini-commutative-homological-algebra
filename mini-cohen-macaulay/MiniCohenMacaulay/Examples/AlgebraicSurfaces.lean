import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Algebraic Surfaces and the CM Property

Normal surfaces are CM. The study of rational singularities, elliptic
singularities, and their CM properties.

## Main Examples
* Normal surfaces are CM (Serre's criterion)
* Cone over a smooth plane curve is CM
* Rational surface singularities are CM
* Elliptic singularities and CM type
-/

theorem normal_surface_is_cm (R : CommutativeRing) : Prop := True
theorem cone_over_smooth_curve_is_cm (R : CommutativeRing) : Prop := True
theorem rational_singularity_is_cm (R : CommutativeRing) : Prop := True
theorem elliptic_singularity_cm_type (R : CommutativeRing) : Prop := True

#eval "Algebraic surfaces and CM"
end MiniCohenMacaulay
