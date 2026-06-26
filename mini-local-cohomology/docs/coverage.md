# mini-local-cohomology -- Coverage

## Theory Coverage by Module

### Core (3/3)
- [x] Basic.lean -- LocalCohomologyModule, localCohomology, depth, cohomologicalDimension, artinianRing, grothendieckVanishing, hartshorneLichtenbaum, localDuality
- [x] Objects.lean -- CohomologySubmodule, support, associatedPrimes, annihilator, isTorsion, isITorsion, torsionSubmodule
- [x] Laws.lean -- localCohomologyAxiom, independenceOfBase, functoriality, exactnessProperty, depthFormula, dimensionFormula, cohenMacaulayProperty

### Morphisms (3/3)
- [x] Hom.lean -- CohomologyHom, CohomologyNatTrans, cohomologyKernel/Cokernel, inducedCohomologyMap, FlatBaseChange
- [x] Iso.lean -- CohomologyIso, IdealIndependence, MayerVietorisIso
- [x] Equiv.lean -- CohomologyEquiv, DerivedEquivalence, gradedEquivalence, MatlisDuality, LocalDualityEquiv

### Constructions (4/4)
- [x] Products.lean -- tensorProduct, CupProduct, KunnethFormula, YonedaSemigroup
- [x] Universal.lean -- CechComplex, AlternatingCechComplex, KoszulComplex, InjectiveResolution, FlatResolution, DirectLimit
- [x] Subobjects.lean -- Subcomplex, CohomologySubobject, restrictedCohomology, cohomologyOnSupport
- [x] Quotients.lean -- QuotientCohomologyModule, CohomologyCokernel, exact sequences

### Properties (3/3)
- [x] Invariants.lean -- depthOfModule, grade, cohenMacaulayDefect, CastelnuovoMumfordRegularity, isGorenstein, isRegular, isCohenMacaulay
- [x] Preservation.lean -- flatBaseChangePreserves, localizationInvariance, completionInvariance, independenceOfBaseRing, SpectralSequencePreservation
- [x] ClassificationData.lean -- FinitenessData, isFinitelyGeneratedCohomology, isArtinianCohomology, BassNumbers, HilbertFunction, LyubeznikNumbers

### Theorems (4/4)
- [x] Basic.lean -- GrothendieckVanishingNat, HartshorneLichtenbaumVanishing, ArtinianVanishing, ChangeOfRings, DepthCohomologyTheorem, TorsionTheorem
- [x] UniversalProperties.lean -- CohomologyCompletionAdjunction, GrothendieckSpectralSequence, localDualityTheorem, MatlisDualityConnection, MayerVietorisTheorem, FaltingsConnectedness
- [x] Classification.lean -- CohenMacaulayClassification, GorensteinClassification, RegularRingClassification, FinitenessClassification, ArtinianClassification, HunekeLyubeznikTheorem, CompleteIntersectionClassification
- [x] Main.lean -- mainGrothendieckVanishing, mainHartshorneLichtenbaum, mainLocalDuality, finitenessTheorem, depthFormulaTheorem, cohomologicalDimensionBound, artinianFinitenessTheorem

### Examples (2/2)
- [x] Standard.lean -- regularRingExample, gorensteinRingExample, cohenMacaulayExample, polynomial/power series/DVR/complete intersection examples
- [x] Counterexamples.lean -- nonCohenMacaulay, cohomologyNotFinitelyGenerated, hartshorneConnectednessCounterexample, infiniteCohomologicalDimension, torsionNotITorsion

### Bridges (4/4)
- [x] ToAlgebra.lean -- cohomologyAndKrullDimension, integralClosureCohomology, ModuleTheoryBridge, primaryDecompositionCohomology, dedekindDomainCohomology
- [x] ToTopology.lean -- ZariskiCohomology, GrothendieckTopologyCohomology, sheaf/etale cohomology connections, topologicalLocalization
- [x] ToGeometry.lean -- SchemeLocalCohomology, intersectionTheoryCohomology, ChernLocalCohomology, deformation/moduli connections
- [x] ToComputation.lean -- GroebnerCohomologyComputation, DModuleAlgorithm, Macaulay2Interface, lyubeznikNumberComputation, cechComplexComputation, computeDepth

## Summary

Total modules: 23
Fully implemented (skeleton): 23
Coverage: 100%
