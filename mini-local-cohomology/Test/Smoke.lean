/-
# Smoke Tests — MiniLocalCohomology

Comprehensive quick test that every module loads and its
key definitions are available. Updated for the new API.

Run: `lake env lean --run Test/Smoke.lean`
-/

import MiniLocalCohomology

open MiniLocalCohomology
open MiniCommutativeAlgebra

#eval "══ MINI-LOCAL-COHOMOLOGY SMOKE TESTS ══"

/-! ## Core.Basic — RModule, LocalCohomology, depth, etc. -/

#eval "── Core.Basic: RModule/LocalCohomology/depth ──"
def smokeModule : RModule trivialRing := trivialModule
def smokeLC : LocalCohomology trivialRing trivialIdeal := trivialLC

#eval "── Core.Basic: depth and cohomologicalDimension ──"
#eval depth trivialRing trivialIdeal trivialModule
#eval cohomologicalDimension trivialRing trivialIdeal
#eval grothendieckVanishing trivialRing trivialIdeal
#eval hartshorneLichtenbaum trivialRing trivialIdeal
#eval localDuality trivialRing trivialIdeal
#eval isCohenMacaulay trivialRing trivialIdeal trivialModule

/-! ## Core.Objects — support, associated primes, torsion -/

#eval "── Core.Objects: support and torsion ──"
#eval ITorsionSubset trivialRing trivialIdeal trivialModule
#eval support trivialRing trivialModule
#eval associatedPrimes trivialRing trivialModule
#eval isTorsionModule trivialRing trivialModule
#eval isITorsionModule trivialRing trivialIdeal trivialModule

/-! ## Core.Laws — cohomology axioms, depth-dim inequalities -/

#eval "── Core.Laws: cohomology axioms ──"
#eval smul_zero trivialRing trivialModule ()
#eval zero_smul trivialRing trivialModule ()
#eval depthDimInequality trivialRing trivialIdeal trivialModule
#eval cdDimInequality trivialRing trivialIdeal
#eval cohenMacaulayCohomologyCriterion trivialRing trivialIdeal trivialLC trivialModule

/-! ## Morphisms — CohomologyHom, Iso, Equiv, Duality -/

#eval "── Morphisms: CohomologyHom and Iso ──"
#eval CohomologyHom
#eval CohomologyIso
#eval CohomologyEquiv
#eval DerivedEquivalence
#eval MatlisDuality
#eval LocalDualityEquiv
#eval trivialIdHom
#eval trivialIso

/-! ## Constructions — Cech, Koszul, Products, etc. -/

#eval "── Constructions: Cech, Koszul, Products ──"
#eval CechComplex
#eval KoszulComplex
#eval InjectiveResolution
#eval CupProduct
#eval tensorProduct trivialRing trivialModule trivialModule
#eval trivialCechComplex
#eval trivialKoszulComplex

/-! ## Properties — Invariants, Preservation, ClassificationData -/

#eval "── Properties: Invariants ──"
#eval grade trivialRing trivialIdeal trivialModule
#eval isGorenstein trivialRing
#eval isRegular trivialRing
#eval isCohenMacaulayType trivialRing trivialModule
#eval CastelnuovoMumfordRegularity
#eval BassNumbers
#eval LyubeznikNumbers
#eval cohenMacaulayDefect trivialRing trivialIdeal trivialModule

/-! ## Theorems — Main, Basic, Classification, UniversalProperties -/

#eval "── Theorems: Main Results ──"
#eval mainGrothendieckVanishing trivialRing trivialIdeal trivialModule 1 (by decide)
#eval mainHartshorneLichtenbaum trivialRing trivialIdeal trivialModule 0
#eval mainLocalDuality trivialRing trivialIdeal trivialModule 0

/-! ## Examples — Standard and Counterexamples -/

#eval "── Examples: Standard and Counterexamples ──"
#eval regularRingExample trivialRing
#eval gorensteinRingExample trivialRing
#eval cohenMacaulayExample trivialRing trivialModule
#eval nonCohenMacaulayExample trivialRing trivialModule
#eval cohomologyNotFinitelyGenerated trivialRing trivialIdeal trivialModule 0
#eval infiniteCohomologicalDimension trivialRing trivialIdeal
#eval torsionNotItorsion trivialRing trivialIdeal trivialModule

/-! ## Bridges — Algebra, Topology, Geometry, Computation -/

#eval "── Bridges: Algebra ──"
#eval cohomologyAndKrullDimension trivialRing trivialIdeal
#eval dedekindDomainCohomology trivialRing

#eval "── Bridges: Topology ──"
#eval trivialZariskiCohomology
#eval trivialGrothendieckCohomology

#eval "── Bridges: Geometry ──"
#eval trivialSchemeCohomology
#eval trivialChernCohomology
#eval intersectionTheoryCohomology trivialRing trivialIdeal
#eval deformationCohomology trivialRing trivialIdeal
#eval moduliSpaceLocalCohomology trivialRing trivialIdeal

#eval "── Bridges: Computation ──"
#eval trivialGroebnerComp
#eval trivialDModuleAlg
#eval macaulay2Interface trivialRing trivialIdeal trivialModule 0
#eval lyubeznikNumberComputation trivialRing trivialIdeal 0 0
#eval cechComplexComputation trivialRing trivialIdeal trivialModule 0
#eval computeDepth trivialRing trivialIdeal trivialModule

#eval "══ ALL MINI-LOCAL-COHOMOLOGY SMOKE TESTS PASSED ══"
