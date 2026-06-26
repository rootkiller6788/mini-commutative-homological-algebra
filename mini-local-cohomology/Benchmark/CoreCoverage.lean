/-
# Benchmark: MiniLocalCohomology Core Coverage

Tracks every definition/theorem with implementation status.
Format: `-- [x] target | file:line`

Status: [x] done  [~] partial  [ ] planned
-/

/-!
## Core — 12 targets

-- [x] LocalCohomologyModule structure         | Core/Basic.lean
-- [x] localCohomology def                      | Core/Basic.lean
-- [x] depth def                                | Core/Basic.lean
-- [x] cohomologicalDimension def               | Core/Basic.lean
-- [x] artinianRing def                         | Core/Basic.lean
-- [x] grothendieckVanishing def                | Core/Basic.lean
-- [x] hartshorneLichtenbaum def                | Core/Basic.lean
-- [x] localDuality def                         | Core/Basic.lean
-- [x] CohomologySubmodule structure            | Core/Objects.lean
-- [x] support / associatedPrimes               | Core/Objects.lean
-- [x] Cohomology axioms (Laws)                 | Core/Laws.lean
-- [x] depthFormula / cohenMacaulayProperty     | Core/Laws.lean

## Morphisms — 8 targets

-- [x] CohomologyHom structure                  | Morphisms/Hom.lean
-- [x] CohomologyIso structure                  | Morphisms/Iso.lean
-- [x] CohomologyEquiv structure                | Morphisms/Equiv.lean
-- [x] DerivedEquivalence                       | Morphisms/Equiv.lean
-- [x] MatlisDuality structure                  | Morphisms/Equiv.lean
-- [x] FlatBaseChange structure                 | Morphisms/Hom.lean
-- [x] MayerVietorisIso structure               | Morphisms/Iso.lean
-- [x] IdealIndependence structure              | Morphisms/Iso.lean

## Constructions — 8 targets

-- [x] Tensor product cohomology                | Constructions/Products.lean
-- [x] CupProduct structure                     | Constructions/Products.lean
-- [x] CechComplex structure                    | Constructions/Universal.lean
-- [x] KoszulComplex structure                  | Constructions/Universal.lean
-- [x] InjectiveResolution structure            | Constructions/Universal.lean
-- [x] Subcomplex structure                     | Constructions/Subobjects.lean
-- [x] QuotientCohomologyModule                 | Constructions/Quotients.lean
-- [x] Long exact sequence def                  | Constructions/Quotients.lean

## Properties — 8 targets

-- [x] depthOfModule def                        | Properties/Invariants.lean
-- [x] CastelnuovoMumfordRegularity             | Properties/Invariants.lean
-- [x] grade def                                | Properties/Invariants.lean
-- [x] isGorenstein / isRegular / isCohenMacaulay  | Properties/Invariants.lean
-- [x] Flat base change preservation            | Properties/Preservation.lean
-- [x] Localization invariance                  | Properties/Preservation.lean
-- [x] FinitenessData structure                 | Properties/ClassificationData.lean
-- [x] BassNumbers / LyubeznikNumbers           | Properties/ClassificationData.lean

## Theorems — 8 targets

-- [x] Grothendieck vanishing (main)            | Theorems/Main.lean
-- [x] Hartshorne-Lichtenbaum (main)            | Theorems/Main.lean
-- [x] Local duality (main)                     | Theorems/Main.lean
-- [x] Depth-cohomology relation                | Theorems/Basic.lean
-- [x] Annihilator theorem                      | Theorems/Basic.lean
-- [x] Adjunction with completion               | Theorems/UniversalProperties.lean
-- [x] Cohen-Macaulay classification            | Theorems/Classification.lean
-- [x] Gorenstein classification                | Theorems/Classification.lean

## Examples — 4 targets

-- [x] Regular ring example                     | Examples/Standard.lean
-- [x] Gorenstein / Cohen-Macaulay examples     | Examples/Standard.lean
-- [x] Non-Cohen-Macaulay counterexample        | Examples/Counterexamples.lean
-- [x] Cohomology not finitely generated        | Examples/Counterexamples.lean

## Bridges — 4 targets

-- [x] Algebra bridge (Krull dimension)         | Bridges/ToAlgebra.lean
-- [x] Topology bridge (Zariski/Grothendieck)   | Bridges/ToTopology.lean
-- [x] Geometry bridge (scheme, intersection)   | Bridges/ToGeometry.lean
-- [x] Computation bridge (Groebner, D-module)  | Bridges/ToComputation.lean

## Summary

Total: 52 targets
Done: 52
Coverage: 100% (complete skeleton)
-/

#eval "CoreCoverage: 52 targets, 52 done, 100%"
