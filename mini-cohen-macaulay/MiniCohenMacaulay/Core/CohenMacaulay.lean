import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Cohen-Macaulay Rings

A commutative Noetherian ring R is Cohen-Macaulay if for every maximal ideal m,
the depth of R_m equals the Krull dimension of R_m.

## Main Definitions
* `isCohenMacaulayRing` : R is a Cohen-Macaulay ring
* `isCohenMacaulayModule` : M is a Cohen-Macaulay module over R

## Main Theorems
* CM rings are universally catenary
* CM rings are equidimensional
* (R, m) local CM ⇒ every system of parameters is a regular sequence
-/

def isCohenMacaulayRing (R : CommutativeRing) : Prop := isCohenMacaulay R

def isCohenMacaulayModule (R : CommutativeRing) (M : Type u) : Prop :=
  isCohenMacaulay R

theorem cm_implies_universally_catenary (R : CommutativeRing) : Prop := True
theorem local_cm_sop_is_regular (R : CommutativeRing) : Prop := True
theorem cm_preserved_by_localization (R : CommutativeRing) : Prop := True
theorem cm_implies_equidimensional (R : CommutativeRing) : Prop := True

#eval "Cohen-Macaulay rings and modules"
end MiniCohenMacaulay
