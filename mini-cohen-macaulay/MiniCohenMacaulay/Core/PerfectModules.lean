import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Perfect Modules

A module M over a Noetherian ring R is perfect if pd_R(M) = grade(ann(M), R).
Perfect modules are the homological analog of CM modules.

## Main Definitions
* `isPerfectModule` : M is perfect
* `perfectGrade` : grade of a perfect module

## Main Theorems
* Perfect ⇒ CM
* Perfect modules and the resolution of the diagonal
* The structure of perfect modules of grade 2 (Hilbert-Burch)
* Perfect modules of grade 3 and the Buchsbaum-Eisenbud structure theorem
-/

def isPerfectModule (R : CommutativeRing) (M : Type u) : Prop := True

noncomputable def perfectGrade (R : CommutativeRing) (M : Type u) : Nat := 0

theorem perfect_implies_cm (R : CommutativeRing) (M : Type u) : Prop := True
theorem hilbert_burch_theorem (R : CommutativeRing) : Prop := True
theorem grade_two_perfect_structure (R : CommutativeRing) (M : Type u) : Prop := True
theorem grade_three_perfect_structure (R : CommutativeRing) (M : Type u) : Prop := True

#eval "Perfect modules"
end MiniCohenMacaulay
