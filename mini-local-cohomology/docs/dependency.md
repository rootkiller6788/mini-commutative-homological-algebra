# mini-local-cohomology -- Dependencies

## External Dependencies

- **mini-commutative-algebra** — Provides `CommutativeRing`, `Module`, `Ideal`, `PrimeIdeal`, `MaximalIdeal`, `Field`, `PolynomialRing`, `PowerSeriesRing`, `FractionField`, `krullDimension`, `isUFD`, `isPID`, `isDedekindDomain`, `goingUpTheorem`, `goingDownTheorem`
- **mini-derived-functor** — Provides derived functor framework, injective/projective resolutions, Ext/Tor, spectral sequences

## Internal Dependency Graph

```
Core/Basic.lean
  imports: mini-commutative-algebra, mini-derived-functor

Core/Objects.lean
  imports: Core/Basic.lean

Core/Laws.lean
  imports: Core/Basic.lean, Core/Objects.lean

Morphisms/Hom.lean
  imports: Core/Basic.lean

Morphisms/Iso.lean
  imports: Core/Basic.lean, Morphisms/Hom.lean

Morphisms/Equiv.lean
  imports: Core/Basic.lean, Morphisms/Hom.lean

Constructions/Products.lean
  imports: Core/Basic.lean

Constructions/Universal.lean
  imports: Core/Basic.lean

Constructions/Subobjects.lean
  imports: Core/Basic.lean

Constructions/Quotients.lean
  imports: Core/Basic.lean

Properties/Invariants.lean
  imports: Core/Basic.lean

Properties/Preservation.lean
  imports: Core/Basic.lean, Morphisms/Hom.lean

Properties/ClassificationData.lean
  imports: Core/Basic.lean

Theorems/Basic.lean
  imports: Core/Basic.lean

Theorems/UniversalProperties.lean
  imports: Core/Basic.lean, Theorems/Basic.lean

Theorems/Classification.lean
  imports: Core/Basic.lean, Theorems/Basic.lean

Theorems/Main.lean
  imports: Core/Basic.lean, Theorems/Basic.lean, Theorems/UniversalProperties.lean, Theorems/Classification.lean

Examples/Standard.lean
  imports: Core/Basic.lean, Core/Objects.lean, Properties/Invariants.lean

Examples/Counterexamples.lean
  imports: Core/Basic.lean, Properties/Invariants.lean

Bridges/ToAlgebra.lean
  imports: Core/Basic.lean, Theorems/Main.lean

Bridges/ToTopology.lean
  imports: Core/Basic.lean

Bridges/ToGeometry.lean
  imports: Core/Basic.lean

Bridges/ToComputation.lean
  imports: Core/Basic.lean
```

## Dependency Direction

All modules ultimately depend on `Core/Basic.lean`, which depends on:
- `mini-commutative-algebra` (for `CommutativeRing` and related structures)
- `mini-derived-functor` (for derived functor framework)

The package has no circular dependencies.
