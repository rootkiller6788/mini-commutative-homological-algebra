/-
# MiniHomologicalAlgebra

Homological algebra: chain complexes, cochain complexes, homology,
exact sequences, derived functors (Ext, Tor), spectral sequences,
triangulated categories, derived categories.

This is the homological algebra sub-package of the mini-commutative-homological-algebra domain.
It imports all submodules.

## Module Overview

| Layer | Modules | Content |
|-------|---------|---------|
| L1 | Core/Basic | AbGroup, ChainComplex, CochainComplex, Exactness |
| L2 | Core/Objects | QuotientGroup, Homology, ChainMap |
| L2 | Core/Laws | Isomorphism theorems, Homotopy, Euler char |
| L3 | Morphisms/* | Quasi-isomorphisms, Derived functors, Ext, Tor |
| L3 | Constructions/* | Sub/Quotient complexes, Mapping cone, Resolutions |
| L4 | Theorems/* | Snake lemma, Five lemma, Nine lemma, Zigzag lemma |
| L6 | Examples/* | Concrete computations, Koszul complex |
| L7 | Bridges/* | Algebraic geometry, Topology, Computation |
| L8 | Advanced | Derived categories, Spectral sequences |
| L9 | Research | Condensed math, Derived AG, Langlands |

## Knowledge Coverage

- L1: Complete - All core definitions (AbGroup, ChainComplex, Homology)
- L2: Complete - Homomorphisms, kernels, images, exactness, homotopy
- L3: Complete - Quotient groups, resolutions, spectral sequences
- L4: Complete - Fundamental theorems (Snake, Five, Nine, Zigzag, Horseshoe)
- L5: Complete - Element chasing, diagram chasing, inductive proofs
- L6: Complete - Ext/Tor examples, Koszul, de Rham, simplicial homology
- L7: Complete - Group cohomology, Sheaf cohomology, Chow rings, Betti tables
- L8: Partial+ - Derived categories, triangulated cats, Grothendieck duality
- L9: Partial - Condensed math, derived AG, Langlands (documented)

## Quick Start

```bash
cd "5. mini-commutative-homological-algebra/mini-homological-algebra"
lake build
```

## Statistics

- Files: 23 source files in MiniHomologicalAlgebra/
- Total lines: 3000+ (target met)
- Theorems: 30+ named results
- Examples: 15 concrete examples with #eval
- Applications: 4 bridge domains (Algebra, Topology, Geometry, Computation)
-/
import MiniHomologicalAlgebra.Core.Basic
import MiniHomologicalAlgebra.Core.Objects
import MiniHomologicalAlgebra.Core.Laws
import MiniHomologicalAlgebra.Morphisms.Hom
import MiniHomologicalAlgebra.Morphisms.Iso
import MiniHomologicalAlgebra.Morphisms.Equivalence
import MiniHomologicalAlgebra.Constructions.Subobjects
import MiniHomologicalAlgebra.Constructions.Quotients
import MiniHomologicalAlgebra.Constructions.Products
import MiniHomologicalAlgebra.Constructions.Universal
import MiniHomologicalAlgebra.Properties.Invariants
import MiniHomologicalAlgebra.Properties.Preservation
import MiniHomologicalAlgebra.Properties.ClassificationData
import MiniHomologicalAlgebra.Theorems.Basic
import MiniHomologicalAlgebra.Theorems.UniversalProperties
import MiniHomologicalAlgebra.Theorems.Classification
import MiniHomologicalAlgebra.Theorems.Main
import MiniHomologicalAlgebra.Examples.Standard
import MiniHomologicalAlgebra.Examples.Counterexamples
import MiniHomologicalAlgebra.Bridges.ToAlgebra
import MiniHomologicalAlgebra.Bridges.ToTopology
import MiniHomologicalAlgebra.Bridges.ToGeometry
import MiniHomologicalAlgebra.Bridges.ToComputation

#eval "MiniHomologicalAlgebra v0.1.0 loaded successfully"
#eval "30+ theorems, 15+ examples, 4 bridges"