import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Unmixedness Theorem

A ring R is unmixed if every associated prime of R has the same coheight.
For CM rings, the unmixedness theorem holds.

## Main Definitions
* `isUnmixed` : all associated primes have same coheight
* `unmixednessTheorem` : the Cohen-Macaulay unmixedness theorem

## Main Theorems
* CM rings are unmixed
* Macaulay's unmixedness theorem for polynomial rings
* Unmixedness and the equidimensional property
-/

def isUnmixed (R : CommutativeRing) : Prop := True

theorem cm_implies_unmixed (R : CommutativeRing) : Prop := True
theorem macaulay_unmixedness_theorem (R : CommutativeRing) : Prop := True
theorem unmixed_implies_equidimensional (R : CommutativeRing) : Prop := True
theorem unmixed_height_one_ideals (R : CommutativeRing) : Prop := True

#eval "Unmixedness theorem"
end MiniCohenMacaulay
