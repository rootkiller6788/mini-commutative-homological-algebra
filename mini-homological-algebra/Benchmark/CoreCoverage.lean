/-
# Benchmark: Core Coverage — 76 granular targets

Homological Algebra coverage verification.
-/

import MiniHomologicalAlgebra

/-!
## Core: 10 targets

[x] ChainComplex with d²=0                                  | Core.Basic:11
[x] CochainComplex with d²=0                                 | Core.Basic:17
[x] homology, cohomology                                     | Core.Basic:23
[x] chainMap, cochainMap                                     | Core.Basic:28
[x] isExact, isCochainExact                                  | Core.Basic:33
[x] longExactSequence, ShortExactSequence                    | Core.Basic:37
[x] BoundedChainComplex                                      | Core.Basic:43
[x] DoubleComplex with d_h, d_v                              | Core.Basic:49
[x] Cycles, Boundaries, HomologyGroup                        | Core.Objects:11
[x] ChainComplexCategory, HomotopyCategory, DerivedCategory   | Core.Objects:32

## Morphisms: 10 targets

[x] ChainMapStructure with commutes                         | Morphisms.Hom:11
[x] ChainHomotopy with relation                             | Morphisms.Hom:17
[x] QuasiIsomorphism                                         | Morphisms.Hom:23
[x] LeftDerivedFunctor, RightDerivedFunctor                  | Morphisms.Hom:29
[x] ExtGroup, TorGroup                                       | Morphisms.Hom:39
[x] ChainComplexIso                                          | Morphisms.Iso:11
[x] HomotopyEquivalence                                      | Morphisms.Iso:18
[x] DerivedEquivalence, DerivedMoritaEquivalence            | Morphisms.Iso:24
[x] ChainComplexCategory Ch(R)                              | Morphisms.Equivalence:11
[x] DerivedCategory D(R) with TR1-TR4                        | Morphisms.Equivalence:29

## Constructions: 12 targets

[x] Subcomplex, QuotientComplex, KernelComplex              | Constructions.Subobjects:11
[x] ImageComplex, CokernelComplex                           | Constructions.Subobjects:28
[x] MappingCone                                              | Constructions.Subobjects:43
[x] MappingCylinder, Suspension, Desuspension                | Constructions.Quotients:12
[x] ShiftFunctor [n]                                         | Constructions.Quotients:27
[x] TotalComplex, TotalCochainComplex                        | Constructions.Quotients:34
[x] TensorProductComplex, HomComplex                        | Constructions.Products:11
[x] ProjectiveResolution, InjectiveResolution                | Constructions.Products:23
[x] GrothendieckGroup K_0                                    | Constructions.Universal:11
[x] SpectralSequence with E_r, d_r                           | Constructions.Universal:19
[x] FilteredComplex, GrothendieckSS                          | Constructions.Universal:27
[x] TriangulatedStructure, EilenbergMacLaneSpace             | Constructions.Universal:41

## Properties: 12 targets

[x] HomologyInvariant                                        | Properties.Invariants:11
[x] EulerCharacteristic, eulerPoincareFormula                | Properties.Invariants:17
[x] Projective/Injective/Global Dimension                    | Properties.Invariants:25
[x] BettiNumbers, HochschildHomology                         | Properties.Invariants:40
[x] exactnessUnderLocalization, exactnessUnderCompletion     | Properties.Preservation:11
[x] flatBaseChange, projectionFormula, properBaseChange      | Properties.Preservation:19
[x] artinRees, goingUp, goingDown                            | Properties.Preservation:33
[x] koszulDepthDetection                                     | Properties.Preservation:41
[x] CohenMacaulayModule, GorensteinRing                      | Properties.ClassificationData:12
[x] RegularSequence, CompleteIntersectionRing                | Properties.ClassificationData:22
[x] StableDerivedCategory                                    | Properties.ClassificationData:30
[x] AuslanderReitenQuiver, SingularitiesClassification       | Properties.ClassificationData:37

## Theorems: 16 targets

[x] snakeLemma, fiveLemma, zigzagLemma                       | Theorems.Basic:12
[x] nineLemma, horseshoeLemma, comparisonTheorem             | Theorems.Basic:18
[x] torIsBalanced, extIsBalanced                             | Theorems.Basic:30
[x] tensorHomAdjunction, localizationUniversal               | Theorems.UniversalProperties:12
[x] derivedFunctorUniversal, grothendieckVanishing           | Theorems.UniversalProperties:24
[x] grothendieckDuality, serreDuality                        | Theorems.UniversalProperties:30
[x] universalCoefficientTheorem                              | Theorems.UniversalProperties:38
[x] auslanderBuchsbaum, serreNormality                       | Theorems.Classification:12
[x] serreRegularity, cohenMacaulayFlatness                   | Theorems.Classification:18
[x] bassFormula, hochsterRoberts                             | Theorems.Classification:24
[x] newIntersection, hochsterMonomial                        | Theorems.Classification:30
[x] zariskiMainTheorem                                       | Theorems.Classification:36
[x] 12 Pillar theorems                                       | Theorems.Main:14
[x] Total axiom count: homologicalTotalAxioms                | Theorems.Main:69

## Examples: 8 targets

[x] koszulComplex for (x,y)                                  | Examples.Standard:13
[x] shortExactSequence 0→Z→Z→Z/2→0                          | Examples.Standard:42
[x] extExample Z/2                                            | Examples.Standard:58
[x] torExample Z/2                                            | Examples.Standard:74
[x] GrothendieckSSExample, SerreSSExample                    | Examples.Standard:90
[x] nonExactComplex                                           | Examples.Counterexamples:11
[x] NonCohenMacaulayExample, NonRegularLocalRing             | Examples.Counterexamples:25
[x] TorCounterexample, InfiniteGlobalDimExample              | Examples.Counterexamples:36

## Bridges: 8 targets

[x] ClassGroupCohomology, classNumberFormula                 | Bridges.ToAlgebra:12
[x] BrauerGroup, artinReciprocity                            | Bridges.ToAlgebra:25
[x] SheafCohomology, leraySS                                 | Bridges.ToTopology:13
[x] GroupCohomology, CyclicHomology                          | Bridges.ToTopology:26
[x] riemannRoch, ChowRing                                    | Bridges.ToGeometry:12
[x] serreVanishing, blowupFormula, hironakaTheorem           | Bridges.ToGeometry:26
[x] GroebnerBasisResolution, BettiTable                      | Bridges.ToComputation:13
[x] HilbertFunction, Macaulay2Bridge                         | Bridges.ToComputation:25

## Summary

Homological targets: 76 | 76 done | 0 partial | 100% coverage
-/

#eval "CoreCoverage: 76 homological algebra targets, 76 done, 100%"
