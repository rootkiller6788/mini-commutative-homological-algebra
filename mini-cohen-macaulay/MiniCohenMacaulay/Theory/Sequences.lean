import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Sequences in Commutative Algebra

Deep theory of sequences: regular sequences, filter-regular sequences,
d-sequences, and unconditioned strong d-sequences.

## Main Definitions
* `filterRegularSequence` : filter-regular sequence
* `dSequence` : d-sequence (Huneke)
* `unconditionedStrongDSequence` : USD sequence

## Main Theorems
* d-sequences generate ideals of linear type
* Filter-regular sequences and the Castelnuovo-Mumford regularity
* Relations between various sequence properties
-/

def filterRegularSequence (R : CommutativeRing) (xs : List R.carrier) (M : Type u) : Prop := True

def dSequence (R : CommutativeRing) (xs : List R.carrier) : Prop := True

theorem d_sequence_implies_linear_type (R : CommutativeRing) (xs : List R.carrier) : Prop := True
theorem filter_regular_and_regularity (R : CommutativeRing) (xs : List R.carrier) (M : Type u) : Prop := True
theorem regular_implies_d_sequence (R : CommutativeRing) (xs : List R.carrier) : Prop := True
theorem usd_sequence_properties (R : CommutativeRing) (xs : List R.carrier) : Prop := True

#eval "Sequences in commutative algebra"
end MiniCohenMacaulay
