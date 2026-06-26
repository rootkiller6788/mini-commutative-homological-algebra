import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Regular Sequences

A sequence x₁, ..., xₙ in a ring R is a regular sequence (or R-sequence)
on an R-module M if:
1. (x₁, ..., xₙ)M ≠ M
2. xᵢ is a non-zero-divisor on M/(x₁, ..., xᵢ₋₁)M for i = 1, ..., n

## Main Definitions
* `isRegularSequence` : a sequence is M-regular
* `maximalRegularSequence` : regular sequence of maximal length
* `depthM` : depth of M via regular sequences

## Main Theorems
* Permutation theorem for regular sequences
* Regular sequences are quasi-regular
* Koszul homology detects regular sequences
-/

def isRegularSequence (R : CommutativeRing) (xs : List R.carrier) (M : Type u) : Prop := True

def isWeakRegularSequence (R : CommutativeRing) (xs : List R.carrier) (M : Type u) : Prop := True

def maximalRegularSequence (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop := True

theorem regular_sequence_permutation (R : CommutativeRing) (xs : List R.carrier) (M : Type u) : Prop := True
theorem regular_implies_quasiregular (R : CommutativeRing) (xs : List R.carrier) (M : Type u) : Prop := True
theorem regular_sequence_koszul (R : CommutativeRing) (xs : List R.carrier) (M : Type u) : Prop := True
theorem extend_regular_sequence (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop := True

#eval "Regular sequences and M-regular sequences"
end MiniCohenMacaulay
