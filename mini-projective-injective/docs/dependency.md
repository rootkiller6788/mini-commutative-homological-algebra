MiniProjectiveInjective Dependencies
====================================

Internal Module Dependencies:

  Core/Basic.lean
    ├── MiniCommutativeAlgebra.Core.Basic
    └── MiniHomologicalAlgebra.Core.Basic

  Core/Objects.lean
    └── Core/Basic.lean

  Core/Laws.lean
    ├── Core/Basic.lean
    └── Core/Objects.lean

  Morphisms/Hom.lean
    └── Core/Basic.lean

  Morphisms/Iso.lean
    ├── Core/Basic.lean
    └── Morphisms/Hom.lean

  Morphisms/Equivalence.lean
    ├── Core/Basic.lean
    └── Morphisms/Hom.lean

  Constructions/Products.lean
    └── Core/Basic.lean

  Constructions/Universal.lean
    └── Core/Basic.lean

  Constructions/Subobjects.lean
    └── Core/Basic.lean

  Constructions/Quotients.lean
    └── Core/Basic.lean

  Properties/Invariants.lean
    └── Core/Basic.lean

  Properties/Preservation.lean
    └── Core/Basic.lean

  Properties/ClassificationData.lean
    └── Core/Basic.lean

  Theorems/Basic.lean
    └── Core/Basic.lean

  Theorems/UniversalProperties.lean
    ├── Core/Basic.lean
    ├── Morphisms/Equivalence.lean
    └── Constructions/Products.lean

  Theorems/Classification.lean
    ├── Core/Basic.lean
    └── Properties/ClassificationData.lean

  Theorems/Main.lean
    ├── Core/Basic.lean
    ├── Theorems/Basic.lean
    ├── Theorems/UniversalProperties.lean
    └── Theorems/Classification.lean

  Examples/Standard.lean
    └── Core/Basic.lean

  Examples/Counterexamples.lean
    └── Core/Basic.lean

  Bridges/ToAlgebra.lean
    └── Core/Basic.lean

  Bridges/ToComputation.lean
    └── Core/Basic.lean

  Bridges/ToGeometry.lean
    └── Core/Basic.lean

  Bridges/ToTopology.lean
    └── Core/Basic.lean

External Package Dependencies:

  mini-homological-algebra
    └── MiniHomologicalAlgebra.Core.Basic (ChainComplex, CochainComplex)

  mini-commutative-algebra
    └── MiniCommutativeAlgebra.Core.Basic (CommutativeRing)
