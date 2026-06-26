# mini-local-cohomology -- Architecture

## Overview

The local cohomology package formalizes local cohomology theory -- a fundamental tool
in commutative algebra and algebraic geometry developed by Grothendieck. Local cohomology
measures the failure of a module to be supported away from a closed subspace.

## Dependency Graph

```
mini-local-cohomology
├── mini-commutative-algebra (CommutativeRing, Module, Ideal, etc.)
└── mini-derived-functor (derived functors, injective resolutions)
```

## Module Map

```
MiniLocalCohomology/
├── Core/
│   ├── Basic.lean              -- LocalCohomologyModule, localCohomology, depth, cohomologicalDimension
│   ├── Objects.lean            -- CohomologySubmodule, support, associatedPrimes, torsion
│   └── Laws.lean               -- Cohomology axioms, functoriality, exactness, Cohen-Macaulay
├── Morphisms/
│   ├── Hom.lean                -- CohomologyHom, NaturalTransformations, FlatBaseChange
│   ├── Iso.lean                -- CohomologyIso, IdealIndependence, MayerVietorisIso
│   └── Equiv.lean              -- CohomologyEquiv, DerivedEquivalence, MatlisDuality, LocalDualityEquiv
├── Constructions/
│   ├── Products.lean           -- Tensor products, CupProduct, Kunneth formula, YonedaSemigroup
│   ├── Universal.lean          -- CechComplex, KoszulComplex, InjectiveResolution, DirectLimit
│   ├── Subobjects.lean         -- Subcomplex, CohomologySubobject, restricted cohomology
│   └── Quotients.lean          -- QuotientCohomologyModule, exact sequences
├── Properties/
│   ├── Invariants.lean         -- depth, grade, Castelnuovo-Mumford regularity, Gorenstein/regular
│   ├── Preservation.lean       -- Flat base change, localization, completion invariance
│   └── ClassificationData.lean -- Finiteness, Artinian, Bass numbers, Lyubeznik numbers
├── Theorems/
│   ├── Basic.lean              -- Vanishing, independence, depth-cohomology relation, torsion
│   ├── UniversalProperties.lean -- Adjunction, spectral sequences, local duality, Mayer-Vietoris
│   ├── Classification.lean     -- Cohen-Macaulay, Gorenstein, regular, complete intersection
│   └── Main.lean               -- Main theorems: Grothendieck vanishing, Hartshorne-Lichtenbaum, Local Duality
├── Examples/
│   ├── Standard.lean           -- Regular rings, Gorenstein rings, Cohen-Macaulay, polynomial rings
│   └── Counterexamples.lean    -- Non-Cohen-Macaulay, non-finitely generated, pathological cases
└── Bridges/
    ├── ToAlgebra.lean          -- Krull dimension, integral closure, Dedekind domains
    ├── ToTopology.lean         -- Zariski topology, Grothendieck topology, sheaf cohomology
    ├── ToGeometry.lean         -- Schemes, intersection theory, Chern classes, deformation theory
    └── ToComputation.lean      -- Groebner bases, D-module algorithms, Macaulay2 interface
```
