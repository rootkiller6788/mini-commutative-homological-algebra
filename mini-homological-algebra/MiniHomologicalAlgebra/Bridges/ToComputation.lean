/-
# MiniHomologicalAlgebra.Bridges.ToComputation

Bridge: homological algebra → computational algebra.
Groebner bases, Betti tables, Hilbert functions,
free resolutions, Koszul cohomology algorithms.
-/

import MiniHomologicalAlgebra.Bridges.ToGeometry
import MiniMathKernel

open MiniMathKernel
open MiniHomologicalAlgebra

/-! ## Groebner basis for resolution computation -/

structure GroebnerBasisResolution (R : CommRing) (I : Ideal R) where
  groebnerBasis : List R.carrier
  buchbergerAlgorithm : Prop
  computeSyzygies : List (List R.carrier)
  minimalFreeResolution : ChainComplex R

/-! ## Betti table computation -/

structure BettiTable (R : CommRing) (M : Type u) where
  table : ℤ → ℤ → ℕ
  gradedBettiNumbers : ∀ (i j : ℤ), table i j = rank (Tor_i(R/module, M)_j)
  minimalResolution : Prop

def bettiTableFormula : Axiom :=
  Axiom.mk "bettiTableFormula" (Formula.pred 0 [])
    "Betti numbers β_{i,j} encode the ranks of the i-th syzygy module of M in degree j"

/-! ## Hilbert function computation -/

structure HilbertFunction (R : CommRing) (M : Type u) where
  hf : ℤ → ℕ
  hilbertSeries : ℤ → ℚ
  hilbertPolynomial : ℤ → ℚ
  additivityOnExactSequences : Prop

/-! ## Free resolution computation via Koszul -/

structure KoszulResolution (R : CommRing) (sequence : List R.carrier) where
  koszulComplex : ChainComplex R
  isResolutionWhenRegular : Prop
  computeHomologyUntil : ℕ → List ℕ

def hilbertSyzygyAlgorithm : Axiom :=
  Axiom.mk "hilbertSyzygyAlgorithm" (Formula.pred 0 [])
    "The Hilbert syzygy theorem gives an algorithm for computing free resolutions as tensor products of Koszul complexes"

/-! ## Macaulay2/Singular bridge structures -/

structure Macaulay2Bridge where
  raw : String
  parse : String → ChainComplex ({
    carrier := ℤ
    add := (·+·)
    mul := (·*·)
    zero := 0
    one := 1
    neg := (·-·) 0
  } : CommRing)
  outputBettiTable : BettiTable

structure SingularBridge where
  raw : String
  computeGroebner : GroebnerBasisResolution

/-! ## Spectral sequence page computation -/

structure SpectralSequencePageComputation where
  E_r : ℕ₊ → ℤ → ℤ → List ℤ
  computePage : ℕ₊ → ℤ → ℤ → List ℤ
  convergenceCheck : Prop

/-! ## #eval tests -/

#eval "Bridges.ToComputation: GroebnerBasisResolution, BettiTable, bettiTableFormula"
#eval "Bridges.ToComputation: HilbertFunction, KoszulResolution, hilbertSyzygyAlgorithm"
#eval "Bridges.ToComputation: Macaulay2Bridge, SingularBridge, SpectralSequencePageComputation"
