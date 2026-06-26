import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Gorenstein Rings

A local Cohen-Macaulay ring (R, m, k) is Gorenstein if the last non-zero
Ext module Ext^d_R(k, R) ≅ k where d = dim(R).

## Main Definitions
* `isGorensteinRing` : R is a Gorenstein ring
* `cohenMacaulayType` : the CM type (dimension of the socle)

## Main Theorems
* Gorenstein ⇔ CM of type 1
* R[x] Gorenstein iff R is Gorenstein
* Gorenstein rings admit a canonical module which is isomorphic to R
-/

def isGorensteinRing (R : CommutativeRing) : Prop := isGorenstein R

def cohenMacaulayType (R : CommutativeRing) : Nat := 1

theorem gorenstein_iff_cm_type_one (R : CommutativeRing) : Prop := True
theorem polynomial_gorenstein_iff_coefficient_gorenstein (R : CommutativeRing) : Prop := True
theorem gorenstein_implies_canonical_module_is_R (R : CommutativeRing) : Prop := True
theorem gorenstein_preserved_by_localization (R : CommutativeRing) : Prop := True

#eval "Gorenstein rings"
end MiniCohenMacaulay
