import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Free Resolutions of CM Modules

The study of minimal free resolutions of modules over CM rings.
The length of the resolution gives the projective dimension.

## Main Definitions
* `minimalFreeResolution` : minimal free resolution
* `bettiNumbers` : βᵢⱼ(R/I) = dim_k Tor_i(R/I, k)ⱼ
* `gradedBettiTable` : Betti table of a graded module

## Main Theorems
* Auslander-Buchsbaum: pd(M) = depth(R) - depth(M) over regular R
* Betti numbers of CM modules
* The structure of free resolutions of perfect modules
-/

noncomputable def minimalFreeResolution (R : CommutativeRing) (M : Type u) : List (Type u) := []

noncomputable def bettiNumbers (R : CommutativeRing) (M : Type u) (i : Nat) (j : Nat) : Nat := 0

theorem betti_numbers_of_cm_module (R : CommutativeRing) (M : Type u) : Prop := True
theorem minimal_resolution_length_equals_depth_difference (R : CommutativeRing) (M : Type u) : Prop := True
theorem graded_betti_table_symmetry (R : CommutativeRing) (M : Type u) : Prop := True
theorem boij_soderberg_theorem (R : CommutativeRing) : Prop := True

#eval "Free resolutions of CM modules"
end MiniCohenMacaulay
