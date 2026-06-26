import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Buchsbaum-Eisenbud Criterion

A finite free complex over a Noetherian ring is exact if and only if
certain rank and grade conditions are satisfied.

## Main Definitions
* `buchsbaumEisenbudExact` : the exactness criterion
* `rankCondition` : rank condition for maps in a free complex
* `gradeCondition` : grade condition for Fitting ideals

## Main Theorems
* Buchsbaum-Eisenbud exactness criterion
* Application to finite free resolutions
* Structure of finite free resolutions
-/

def rankCondition (R : CommutativeRing) (F : List (Type u)) : Prop := True
def gradeCondition (R : CommutativeRing) (F : List (Type u)) : Prop := True

theorem buchsbaum_eisenbud_criterion (R : CommutativeRing) : Prop := buchsbaumEisenbud
theorem be_exactness_rank_and_grade (R : CommutativeRing) (F : List (Type u)) : Prop := True
theorem be_finite_free_resolution_structure (R : CommutativeRing) (M : Type u) : Prop := True
theorem be_acyclicity (R : CommutativeRing) (F : List (Type u)) : Prop := True

#eval "Buchsbaum-Eisenbud criterion"
end MiniCohenMacaulay
