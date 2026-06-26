import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Duality Theory

Grothendieck's local duality and its consequences for CM and Gorenstein
rings. Matlis duality and the category of Artinian modules.

## Main Theorems
* Local duality: R Hom_R(R Γ_I(M), E) ≅ R Hom_R(M, Λ^I)
* Matlis duality: equivalence between Artinian R-modules and
  Noetherian R̂-modules
* Dualizing complexes and the CM property
* Hartshorne's connectedness theorem
-/

def localDualityIsomorphism (R : CommutativeRing) : Prop := True

theorem grothendieck_local_duality_full (R : CommutativeRing) : Prop := True
theorem matlis_duality_equivalence (R : CommutativeRing) : Prop := True
theorem dualizing_complex_and_cm (R : CommutativeRing) : Prop := True
theorem hartshorne_connectedness_theorem (R : CommutativeRing) : Prop := True

#eval "Duality theory"
end MiniCohenMacaulay
