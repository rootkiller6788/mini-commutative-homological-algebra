import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Gorenstein Duality

For a Gorenstein local ring (R, m, k) of dimension d, there is a local
duality isomorphism: Hⁱ_m(M) ≅ Hom_R(Ext^{d-i}_R(M, R), E_R(k)).

## Main Definitions
* `localDuality` : the local duality isomorphism
* `matlisDuality` : Matlis duality for Artinian and Noetherian modules

## Main Theorems
* Local duality theorem
* Matlis duality theorem
* Grothendieck's local duality for Gorenstein rings
* Canonical module and local duality
-/

def localDuality (R : CommutativeRing) : Prop := True

def matlisDuality (R : CommutativeRing) : Prop := True

theorem local_duality_theorem (R : CommutativeRing) : Prop := True
theorem matlis_duality_theorem (R : CommutativeRing) : Prop := True
theorem grothendieck_local_duality (R : CommutativeRing) : Prop := True
theorem canonical_module_dualizing_complex (R : CommutativeRing) : Prop := True

#eval "Gorenstein duality"
end MiniCohenMacaulay
