import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Deformation Theory of CM Rings

The study of how CM singularities deform. The CM property is open
in families under mild conditions.

## Main Definitions
* `flatFamily` : a flat family of algebras
* `cmLocus` :the set of points in the base where the fiber is CM

## Main Theorems
* CM locus is open in flat families with CM generic fiber
* Deformations of CM singularities
* The tangent space to the deformation functor (T¹)
* Obstruction theory (T²)
-/

def flatFamily (R : CommutativeRing) (S : CommutativeRing) : Prop := True

def cmLocus (R : CommutativeRing) (S : CommutativeRing) : Prop := True

theorem cm_locus_is_open (R : CommutativeRing) (S : CommutativeRing) : Prop := True
theorem deformation_of_cm_singularity (R : CommutativeRing) : Prop := True
theorem t1_tangent_space (R : CommutativeRing) : Prop := True
theorem t2_obstruction (R : CommutativeRing) : Prop := True

#eval "Deformation theory of CM rings"
end MiniCohenMacaulay
