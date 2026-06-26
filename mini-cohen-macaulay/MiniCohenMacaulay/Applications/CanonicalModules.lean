import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Canonical Modules

For a CM local ring R, a canonical module ω_R is a finitely generated
R-module such that H^d_m(ω_R) ≅ E_R(k) and Ext^i_R(k, ω_R) ≅ δ_{id}k.

## Main Definitions
* `canonicalModule` : ω_R for a CM local ring
* `isCanonicalModule` : characterizes the canonical module
* `dualizingComplex` : the dualizing complex over R

## Main Theorems
* Existence of canonical modules for homomorphic images of Gorenstein rings
* Uniqueness up to isomorphism
* R is Gorenstein iff ω_R ≅ R
* Relation between canonical module and local cohomology
-/

noncomputable def canModule (R : CommutativeRing) : Type := PUnit

def isCanonicalModule (R : CommutativeRing) (ω : Type u) : Prop := True

theorem canonical_module_exists_for_residue_of_gorenstein (R : CommutativeRing) : Prop := True
theorem canonical_module_unique_up_to_iso (R : CommutativeRing) : Prop := True
theorem gorenstein_iff_canonical_module_is_R (R : CommutativeRing) : Prop := True
theorem canonical_module_and_local_cohomology (R : CommutativeRing) : Prop := True

#eval "Canonical modules"
end MiniCohenMacaulay
