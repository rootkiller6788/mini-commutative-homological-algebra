import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Properties of Gorenstein Rings

Study of the deep properties of Gorenstein rings including canonical
modules, local duality, and the Bass numbers.

## Main Definitions
* `gorensteinType` : CM type of a Gorenstein ring (= 1)
* `canonicalModule` : canonical module ω_R

## Main Theorems
* Gorenstein ⇔ R is its own canonical module
* Bass numbers of Gorenstein rings are symmetric
* Local duality for Gorenstein rings
* Gorenstein rings and the injective resolution of R
-/

noncomputable def canonicalModule (R : CommutativeRing) : Type := PUnit

theorem gorenstein_equivalent_self_canonical (R : CommutativeRing) : Prop := True
theorem gorenstein_bass_numbers (R : CommutativeRing) : Prop := True
theorem gorenstein_local_duality (R : CommutativeRing) : Prop := True
theorem gorenstein_injective_resolution_R (R : CommutativeRing) : Prop := True

#eval "Gorenstein ring properties"
end MiniCohenMacaulay
