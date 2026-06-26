/-
# Benchmark: MiniProjectiveInjective Core Coverage

Tracks every definition/theorem with implementation status.
Format: `-- [x] target | file:line`

Status: [x] done  [~] partial  [ ] planned
-/

/-!
## Core -- 12 targets

-- [x] isProjective                                 | Core/Basic.lean
-- [x] isInjective                                  | Core/Basic.lean
-- [x] isFlat                                       | Core/Basic.lean
-- [x] ProjectiveResolution structure               | Core/Basic.lean
-- [x] InjectiveResolution structure                | Core/Basic.lean
-- [x] projectiveDimension                          | Core/Basic.lean
-- [x] injectiveDimension                           | Core/Basic.lean
-- [x] globalDimension                              | Core/Basic.lean
-- [x] comparisonTheorem                            | Core/Basic.lean
-- [x] horseshoeLemma                               | Core/Basic.lean
-- [x] ProjectiveModule/InjectiveModule/FlatModule  | Core/Objects.lean
-- [x] registerProjectiveInjective                  | Core/Objects.lean
-- [~] Core.Laws stub                               | Core/Laws.lean

## Morphisms -- 3 targets

-- [x] ModuleHom structure                          | Morphisms/Hom.lean
-- [x] ModuleHom.id / ModuleHom.comp                | Morphisms/Hom.lean
-- [x] ChainMap / CochainMap                        | Morphisms/Hom.lean
-- [x] ModuleIso structure                          | Morphisms/Iso.lean
-- [x] ChainIso structure                           | Morphisms/Iso.lean
-- [x] ChainHomotopy structure                      | Morphisms/Equivalence.lean
-- [x] ChainHomotopyEquiv structure                 | Morphisms/Equivalence.lean
-- [x] QuasiIso structure                           | Morphisms/Equivalence.lean

## Constructions -- 4 targets

-- [x] DirectSum / DirectProduct                    | Constructions/Products.lean
-- [~] Universal stub                               | Constructions/Universal.lean
-- [~] Subobjects stub                              | Constructions/Subobjects.lean
-- [~] Quotients stub                               | Constructions/Quotients.lean

## Properties -- 3 stubs

-- [~] Invariants stub                              | Properties/Invariants.lean
-- [~] Preservation stub                            | Properties/Preservation.lean
-- [~] ClassificationData stub                      | Properties/ClassificationData.lean

## Theorems -- 4 stubs

-- [~] Basic stub                                   | Theorems/Basic.lean
-- [~] UniversalProperties stub                     | Theorems/UniversalProperties.lean
-- [~] Classification stub                          | Theorems/Classification.lean
-- [~] Main stub                                    | Theorems/Main.lean

## Examples -- 2 targets

-- [x] vectorSpaceProjective / vectorSpaceInjective | Examples/Standard.lean
-- [~] Counterexamples stub                         | Examples/Counterexamples.lean

## Bridges -- 4 stubs

-- [~] ToAlgebra stub                               | Bridges/ToAlgebra.lean
-- [~] ToComputation stub                           | Bridges/ToComputation.lean
-- [~] ToGeometry stub                              | Bridges/ToGeometry.lean
-- [~] ToTopology stub                              | Bridges/ToTopology.lean

## Summary

Total: 32 targets
Done: 18
Stub: 14
Coverage: 56% (core done, expansions stubbed)
-/

#eval "CoreCoverage: 32 targets, 18 done, 14 stubs"
