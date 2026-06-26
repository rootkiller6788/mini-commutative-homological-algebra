# MiniHomologicalAlgebra API Reference

## Core (3 files)

| File | Description |
|------|-------------|
| `Core/Basic.lean` | ChainComplex, CochainComplex, homology, cohomology, chainMap, isExact, ShortExactSequence, BoundedChainComplex, DoubleComplex |
| `Core/Objects.lean` | Cycles, Boundaries, HomologyGroup, Cocyles, Coboundaries, CohomologyGroup, ChainComplexCategory, HomotopyCategory, DerivedCategory |
| `Core/Laws.lean` | 19 axioms: complex (3), homology (5), lemmas (4), derived functor (4), spectral sequence (3) |

## Constructions (4 files)

| File | Description |
|------|-------------|
| `Constructions/Subobjects.lean` | Subcomplex, QuotientComplex, KernelComplex, ImageComplex, CokernelComplex, MappingCone |
| `Constructions/Quotients.lean` | MappingCylinder, Suspension, Desuspension, ShiftFunctor, TotalComplex, TotalCochainComplex |
| `Constructions/Products.lean` | TensorProductComplex, HomComplex, ProjectiveResolution, InjectiveResolution, FlatResolution |
| `Constructions/Universal.lean` | GrothendieckGroup, SpectralSequence, FilteredComplex, GrothendieckSpectralSequence, TriangulatedStructure, EilenbergMacLane |

## Morphisms (3 files)

| File | Description |
|------|-------------|
| `Morphisms/Hom.lean` | ChainMapStructure, ChainHomotopy, QuasiIsomorphism, LeftDerivedFunctor, RightDerivedFunctor, ExtGroup, TorGroup, HyperDerivedFunctor |
| `Morphisms/Iso.lean` | ChainComplexIso, HomotopyEquivalence, DerivedEquivalence, DerivedMoritaEquivalence, QuasiIsomorphismCategory |
| `Morphisms/Equivalence.lean` | ChainComplexCategory, HomotopyCategory, DerivedCategory (full TR1-TR4), DerivedCategoryLocalization, ResolutionComparison |

## Properties (3 files)

| File | Description |
|------|-------------|
| `Properties/Invariants.lean` | HomologyInvariant, EulerCharacteristic, ProjectiveDimension, InjectiveDimension, GlobalDimension, BettiNumbers, HochschildHomology |
| `Properties/Preservation.lean` | exactnessUnderLocalization, flatBaseChange, projectionFormula, properBaseChange, artinRees, goingUp, goingDown, koszulDepthDetection |
| `Properties/ClassificationData.lean` | CohenMacaulayModule, GorensteinRing, RegularSequence, CompleteIntersectionRing, StableDerivedCategory, HochsterRobertsData, AuslanderReitenQuiver, SingularitiesClassification |

## Theorems (4 files)

| File | Description |
|------|-------------|
| `Theorems/Basic.lean` | snakeLemma, fiveLemma, zigzagLemma, nineLemma, horseshoeLemma, comparisonTheorem, torIsBalanced, extIsBalanced |
| `Theorems/UniversalProperties.lean` | tensorHomAdjunction, localizationUniversal, completionUniversal, derivedFunctorUniversal, grothendieckVanishing, grothendieckDuality, serreDuality, universalCoefficientTheorem |
| `Theorems/Classification.lean` | auslanderBuchsbaum, serreNormality, serreRegularity, cohenMacaulayFlatness, bassFormula, hochsterRoberts, newIntersection, hochsterMonomial, zariskiMainTheorem |
| `Theorems/Main.lean` | 12 pillar theorems, total axiom inventory (homologicalTotalAxioms) |

## Examples (2 files)

| File | Description |
|------|-------------|
| `Examples/Standard.lean` | KoszulComplex, SES 0→Z→Z→Z/2→0, Ext¹(Z/2,Z)≅Z/2, Tor¹(Z/2,Z/2)≅Z/2, GrothendieckSS, SerreSS, DeRhamExample, EilenbergMacLaneExample |
| `Examples/Counterexamples.lean` | nonExactComplex, NonCohenMacaulayExample, NonRegularLocalRing, TorCounterexample, NonConvergentSS, InfiniteGlobalDimExample |

## Bridges (4 files)

| File | Description |
|------|-------------|
| `Bridges/ToAlgebra.lean` | ClassGroupCohomology, classNumberFormula, hilbertTheorem90, BrauerGroup, artinReciprocity, localClassFieldTheory, HeckeAlgebra, shimuraTaniyama |
| `Bridges/ToTopology.lean` | SheafCohomology, leraySpectralSequence, cechDerivedComparison, GroupCohomology, CyclicHomology, HochschildKTheory, eilenbergMacLaneTheorem, deRhamTheorem |
| `Bridges/ToGeometry.lean` | riemannRochTheorem, ChowRing, serreVanishing, serreDualityCoherent, blowupFormula, hironakaTheorem, BirationalDerivedCategory, DeligneMumfordStack |
| `Bridges/ToComputation.lean` | GroebnerBasisResolution, BettiTable, bettiTableFormula, HilbertFunction, KoszulResolution, hilbertSyzygyAlgorithm, Macaulay2Bridge, SingularBridge, SpectralSequencePageComputation |

## Tests (6 files)

| File | Description |
|------|-------------|
| `Test/Smoke.lean` | Full smoke test of all modules |
| `Test/Core/Basic.lean` | Core structure construction tests |
| `Test/Core/Laws.lean` | Axiom enumeration tests |
| `Test/Core/Objects.lean` | Cycle/homology/category tests |
| `Test/Properties.lean` | Invariant and property tests |
| `Test/Theorems.lean` | Pillar theorem inventory tests |

## Benchmarks (6 files)

| File | Description |
|------|-------------|
| `Benchmark/CoreCoverage.lean` | 76-target coverage matrix |
| `Benchmark/MIT.lean` | MIT 18.905 crosswalk (12 targets) |
| `Benchmark/Harvard.lean` | Harvard 231br crosswalk (12 targets) |
| `Benchmark/Princeton.lean` | Princeton MAT 560 crosswalk (12 targets) |
| `Benchmark/OxfordPartC.lean` | Oxford C4.3 crosswalk (12 targets) |
| `Benchmark/CambridgePartIII.lean` | Cambridge Part III crosswalk (12 targets) |
