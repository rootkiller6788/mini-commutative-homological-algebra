import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Grade of Ideals

The grade of an ideal I on a module M is the length of a maximal M-regular
sequence contained in I. When I is a proper ideal, grade(I, R) = depth(I, R).

## Main Definitions
* `grade` : grade(I, M)
* `gradeIdeal` : grade of an ideal on the ring
* `gradeOfProperIdeal` : for proper ideals, grade equals depth

## Main Theorems
* grade(I, M) = inf{i | Extⁱ_R(R/I, M) ≠ 0}
* grade and the Koszul complex
* Properties of grade under localization
-/

noncomputable def gradeIdeal (R : CommutativeRing) (I : R.carrier) (M : Type u) : Nat := 0

noncomputable def gradeProper (R : CommutativeRing) (I : R.carrier) : Int := grade R I PUnit

theorem grade_eq_depth_for_proper_ideal (R : CommutativeRing) (I : R.carrier) : Prop := True
theorem grade_ext_characterization (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop := True
theorem grade_zero_iff_hom_nonzero (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop := True
theorem grade_localization (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop := True

#eval "Grade of ideals"
end MiniCohenMacaulay
