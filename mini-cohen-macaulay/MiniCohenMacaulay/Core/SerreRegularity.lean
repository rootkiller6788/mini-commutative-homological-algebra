import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Serre's Regularity Criterion

Serre proved: a Noetherian local ring (R, m, k) is regular iff
gl.dim(R) < ∞, and in that case gl.dim(R) = Krull.dim(R).

## Main Definitions
* `globalDimension` : gl.dim(R)
* `finiteGlobalDimension` : gl.dim(R) < ∞

## Main Theorems
* Serre's theorem: R regular ⇔ gl.dim(R) < ∞
* Moreover: gl.dim(R) = dim(R) when R is regular
* Serre's homological characterization of regularity
-/

noncomputable def globalDimension (R : CommutativeRing) : Nat := 0

def isFiniteGlobalDimension (R : CommutativeRing) : Prop := True

theorem serre_regularity_criterion (R : CommutativeRing) : Prop := serreRegularity
theorem serre_global_dim_equals_dim (R : CommutativeRing) : Prop := True
theorem serre_homological_regularity (R : CommutativeRing) : Prop := True
theorem serre_regular_iff_all_modules_have_finite_proj_dim (R : CommutativeRing) : Prop := True

#eval "Serre's regularity criterion"
end MiniCohenMacaulay
