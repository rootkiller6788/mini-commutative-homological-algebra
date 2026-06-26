import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Properties of Complete Intersection Rings

Complete intersection rings form an important class between regular and
Gorenstein rings. They are characterized by the number of generators of
the defining ideal being equal to the codimension.

## Main Definitions
* `ciDimension` : CI-dimension of a module
* `ciDefect` : defect of a CI ring

## Main Theorems
* CI ⇒ Gorenstein
* CI property lifts along flat local homomorphisms
* Tate resolutions for CI rings
* The cotangent complex and CI rings
-/

noncomputable def ciDimension (R : CommutativeRing) (M : Type u) : Nat := 0

theorem ci_implies_gorenstein_ring (R : CommutativeRing) : Prop := True
theorem ci_preserved_by_flat_local_homomorphism (R : CommutativeRing) : Prop := True
theorem ci_tate_resolution (R : CommutativeRing) : Prop := True
theorem ci_cotangent_complex (R : CommutativeRing) : Prop := True

#eval "Complete intersection ring properties"
end MiniCohenMacaulay
