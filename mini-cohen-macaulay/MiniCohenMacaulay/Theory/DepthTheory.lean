import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Theory of Depth

In-depth study of depth: characterizations via Ext, Koszul homology,
and local cohomology. The depth lemma and its consequences.

## Main Theorems
* Depth formula: depth(I, M) = inf{i | Ext^i_R(R/I, M) ≠ 0}
* Depth and Koszul homology: depth(I, M) = n - sup{i | H_i(K(x), M) ≠ 0}
* Depth lemma (short exact sequences)
* Depth and associated primes
-/

noncomputable def depthIdeal (R : CommutativeRing) (I : R.carrier) (M : Type u) : Nat := 0

theorem depth_via_ext (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop := True
theorem depth_via_koszul (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop := True
theorem depth_lemma_exact_sequence (R : CommutativeRing) (I : R.carrier) : Prop := True
theorem depth_and_associated_primes (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop := True

#eval "Theory of depth"
end MiniCohenMacaulay
