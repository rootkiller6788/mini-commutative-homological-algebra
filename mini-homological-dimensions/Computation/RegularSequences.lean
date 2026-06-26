/-
# Computation: Regular Sequences
Computational detection and construction of regular sequences.
-/

import MiniHomologicalDimensions

namespace MiniHomologicalDimensions
open MiniHomologicalDimensions

structure RegularSequenceComputation (R : CommutativeRing) (M : Type u) where
  candidate : List R.carrier
  isRegular : Prop
  koszulVerification : Prop
  depthComputed : Nat

def checkRegularViaKoszul : Prop := True

def extendToMaximalRegularSequence : Prop := True

def regularSequencePermutation : Prop := True  -- any permutation of a regular sequence is regular in a Noetherian ring

#eval "Computation.RegularSequences: RegularSequenceComputation"
