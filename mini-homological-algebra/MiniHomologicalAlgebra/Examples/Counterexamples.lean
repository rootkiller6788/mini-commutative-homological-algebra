/-
# MiniHomologicalAlgebra.Examples.Counterexamples

Counterexamples: non-exact complexes, non-Cohen-Macaulay modules,
non-regular rings, Tor counterexample, exotic spectral sequences.
-/

import MiniHomologicalAlgebra.Examples.Standard
import MiniMathKernel

open MiniMathKernel
open MiniHomologicalAlgebra

/-! ## Non-exact chain complex -/

def nonExactComplex : ChainComplex ({
  carrier := ℤ
  add := (·+·)
  mul := (·*·)
  zero := 0
  one := 1
  neg := (·-·) 0
} : CommRing) where
  modules := fun n => ℤ
  differential := fun n x => 0
  dd_zero := by intro n x; simp

/-! ## Non-Cohen-Macaulay module example -/

structure NonCohenMacaulayExample (R : CommRing) where
  module : Type u
  isNotCM : Prop  -- depth(M) < dim(M)
  counterexample : ∃ (M : Type u), ¬ CohenMacaulayModule R M

/-! ## Non-regular local ring -/

structure NonRegularLocalRing where
  ring : CommRing
  isLocalRing : Prop
  notRegular : Prop  -- embedding dimension ≠ Krull dimension
  minimalGenerators : List ring.carrier
  requiresMoreGenerators : Prop

/-! ## Tor counterexample: Tor not vanishing -/

structure TorCounterexample (R : CommRing) (A B : Type u) where
  nonVanishingIndex : ℤ
  torAtN : TorGroup R A B
  isNonTrivial : torAtN.Tor_n nonVanishingIndex ≠ PUnit

/-! ## Non-convergent spectral sequence -/

structure NonConvergentSSExample where
  spectralSequence : SpectralSequence ({
    carrier := ℤ
    add := (·+·)
    mul := (·*·)
    zero := 0
    one := 1
    neg := (·-·) 0
  } : CommRing)
  doesNotConverge : ¬ spectralSequence.convergence

/-! ## Counterexample to global dimension finiteness -/

structure InfiniteGlobalDimExample (R : CommRing) where
  ring : CommRing
  infiniteGlobalDim : ¬ ∃ (n : ℕ), GlobalDimension.mk R |>.glDim n
  argument : torCounterexample : (∀ (n : ℕ), Tor_n(R, R/m, R/m) ≠ 0) for m maximal

/-! ## #eval tests -/

#eval "Examples.Counterexamples: nonExactComplex, NonCohenMacaulayExample, NonRegularLocalRing"
#eval "Examples.Counterexamples: TorCounterexample, NonConvergentSSExample, InfiniteGlobalDimExample"
