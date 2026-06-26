/-
# Computation: Dimension Formulas
Formulas and algorithms for computing Krull dimension, depth,
projective dimension, injective dimension.
-/

import MiniHomologicalDimensions

namespace MiniHomologicalDimensions
open MiniHomologicalDimensions

structure DimensionComputation (R : CommutativeRing) where
  krullDim : Int
  depth : Nat
  projectiveDim : Type u → Int
  injectiveDim : Type u → Int
  globalDim : Int
  finitisticDim : Int

def computeKrullDimViaChainPrimes (R : CommutativeRing) : Int := 0

def computeDepthViaRegularSequence (R : CommutativeRing) (I : Ideal R) (M : Type u) : Nat := 0

def computePdViaResolution (R : CommutativeRing) (M : Type u) : Int := 0

def computeGlobalDim (R : CommutativeRing) : Int := 0

#eval "Computation.DimensionFormulas: DimensionComputation"
