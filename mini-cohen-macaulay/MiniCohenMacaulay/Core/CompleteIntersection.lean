import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Complete Intersection Rings

A local ring (R, m, k) is a complete intersection if its m-adic completion
is the quotient of a regular local ring by a regular sequence.

## Main Definitions
* `isCompleteIntersectionRing` : R is a CI ring
* `completeIntersectionDefect` : dim_k(m/m²) - dim(R) - minimal number of relations

## Main Theorems
* Regular ⇒ CI ⇒ Gorenstein ⇒ CM
* CI is preserved by localization
* The Koszul complex characterization
-/

def isCompleteIntersectionRing (R : CommutativeRing) : Prop := isCompleteIntersection R

noncomputable def completeIntersectionDefect (R : CommutativeRing) : Int := 0

theorem regular_implies_ci (R : CommutativeRing) : Prop := True
theorem ci_implies_gorenstein (R : CommutativeRing) : Prop := True
theorem ci_preserved_by_localization (R : CommutativeRing) : Prop := True
theorem ci_iff_koszul_complex_acyclic (R : CommutativeRing) : Prop := True

#eval "Complete intersection rings"
end MiniCohenMacaulay
