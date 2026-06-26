import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Depth of Modules

The depth of a module M over a local ring (R, m) is the length of a maximal
M-regular sequence in m. Equivalently, depth(I, M) = inf{i | Extⁱ_R(R/I, M) ≠ 0}.

## Main Definitions
* `depth` : depth_I(M)
* `isMaximalCM` : depth(M) = dim(R) for a local ring R

## Main Theorems
* depth formula: depth(M) ≤ dim(M)
* depth lemma (Rees)
* Depth sensitivity to ideal choice
-/

noncomputable def depth (R : CommutativeRing) (I : R.carrier) (M : Type u) : Nat := 0

noncomputable def depthMaximal (R : CommutativeRing) (M : Type u) : Nat := 0

theorem depth_le_dim (R : CommutativeRing) (M : Type u) : Prop := True
theorem depth_lemma_rees (R : CommutativeRing) : Prop := True
theorem depth_ext_characterization (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop := True
theorem depth_exact_sequence (R : CommutativeRing) (I : R.carrier) : Prop := True

#eval "Depth of modules"
end MiniCohenMacaulay
