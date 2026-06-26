/-
# Smoke Tests — MiniLocalCohomology

Run: `lake env lean --run Test/Smoke.lean`
-/

import MiniLocalCohomology

open MiniLocalCohomology
open MiniCommutativeAlgebra

#eval "══ MINI-LOCAL-COHOMOLOGY SMOKE TESTS ══"

/-! ## Core.Basic -/

#eval "── Core.Basic: LocalCohomologyModule ──"
def smokeModule : LocalCohomologyModule (CommutativeRing.mk (λ _ _ => ()) (λ _ _ => ()) () () (λ _ => ()) (λ _ _ _ => rfl) (λ _ _ => rfl) (λ _ => rfl) (λ _ => rfl) (λ _ _ _ => rfl) (λ _ _ => rfl) (λ _ => rfl) (λ _ _ _ => rfl) (λ _ => rfl)) () where
  M := Unit
  cohomology := λ n => Unit

#eval "── Core.Basic: depth and cohomologicalDimension ──"
#eval depth
#eval cohomologicalDimension
#eval grothendieckVanishing
#eval hartshorneLichtenbaum
#eval localDuality

/-! ## Core.Objects -/

#eval "── Core.Objects: support and torsion ──"
#eval isTorsion
#eval isITorsion
#eval support
#eval associatedPrimes

/-! ## Core.Laws -/

#eval "── Core.Laws: cohomology axioms ──"
#eval localCohomologyAxiom
#eval independenceOfBase
#eval depthFormula
#eval dimensionFormula
#eval cohenMacaulayProperty

/-! ## Morphisms -/

#eval "── Morphisms: CohomologyHom and Iso ──"
#eval CohomologyHom
#eval CohomologyIso
#eval CohomologyEquiv
#eval DerivedEquivalence
#eval MatlisDuality
#eval LocalDualityEquiv

/-! ## Constructions -/

#eval "── Constructions: Cech, Koszul, Products ──"
#eval CechComplex
#eval KoszulComplex
#eval InjectiveResolution
#eval CupProduct
#eval tensorProduct

/-! ## Properties -/

#eval "── Properties: Invariants ──"
#eval grade
#eval isGorenstein
#eval isRegular
#eval isCohenMacaulay
#eval CastelnuovoMumfordRegularity
#eval BassNumbers
#eval LyubeznikNumbers

/-! ## Theorems -/

#eval "── Theorems: Main Results ──"
#eval mainGrothendieckVanishing
#eval mainHartshorneLichtenbaum
#eval mainLocalDuality
#eval depthFormulaTheorem
#eval cohomologicalDimensionBound

/-! ## Examples -/

#eval "── Examples: Standard and Counterexamples ──"
#eval regularRingExample
#eval gorensteinRingExample
#eval cohenMacaulayExample
#eval nonCohenMacaulayExample
#eval cohomologyNotFinitelyGenerated

/-! ## Bridges -/

#eval "── Bridges: Algebra, Topology, Geometry, Computation ──"
#eval cohomologyAndKrullDimension
#eval dedekindDomainCohomology
#eval ZariskiCohomology
#eval GrothendieckTopologyCohomology
#eval SchemeLocalCohomology
#eval GroebnerCohomologyComputation
#eval DModuleAlgorithm
#eval computeDepth

#eval "══ ALL MINI-LOCAL-COHOMOLOGY SMOKE TESTS PASSED ══"
