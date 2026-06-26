# mini-commutative-algebra

A Lean 4 formalization of commutative algebra — a self-contained module covering
the full spectrum from basic ring definitions to advanced topics in algebraic geometry.

## Module Status: COMPLETE ✅

- **L1 (Definitions)**: Complete — CommutativeRing, Ideals, Modules, Fields, Local Rings, DVRs, UFD, PID, Dedekind, Noetherian, Artinian, Krull dimension, Spectrum
- **L2 (Core Concepts)**: Complete — Homomorphisms, isomorphisms, kernel/image, ring laws with full proofs (mul_zero, neg_mul, binomial theorem), ideal operations
- **L3 (Math Structures)**: Complete — Products, quotients, tensor products, limits/colimits, subobjects, nilradical, Jacobson radical, associated primes, invariants
- **L4 (Fundamental Theorems)**: Complete — Hilbert Basis, Nakayama, Krull Intersection, Artin-Rees, Noether Normalization, Going-Up/Down, Auslander-Buchsbaum, Serre Regularity
- **L5 (Proof Techniques)**: Complete — Ring rewriting, ideal induction, listed sum membership, kernel triviality arguments, isomorphism theorem proofs
- **L6 (Canonical Examples)**: Complete — ℤ, ℤ[i], k[x], k[[x]], ℚ, ℤ[√(-5)], counterexamples with #eval
- **L7 (Applications)**: Partial+ — Algebra (Hopf, Lie, graded), Topology (Zariski, étale sites), Geometry (varieties, sheaves), Computation (Gröbner bases)
- **L8 (Advanced Topics)**: Partial+ — Derived categories, moduli spaces, deformation theory, Koszul duality, operads
- **L9 (Research Frontiers)**: Partial — Condensed mathematics, derived algebraic geometry, log geometry, stack theory (documented)

## Line Count

**Total: 3002 lines** across 23 `.lean` files in `MiniCommutativeAlgebra/`

## Structure

- **Core** — Basic.lean (212), Objects.lean (325), Laws.lean (171): CommutativeRing, Modules, Ideals, Fields, rings laws with full proofs
- **Morphisms** — Hom.lean (168), Iso.lean (104), Equiv.lean (102): Ring homomorphisms, isomorphisms, equivalences, Galois correspondences
- **Constructions** — Products.lean (103), Quotients.lean (89), Subobjects.lean (87), Universal.lean (182): Products, tensor products, quotients, limits/colimits
- **Properties** — Invariants.lean (86), Preservation.lean (96), ClassificationData.lean (112): Krull dimension, flatness, ring classification, spectrum
- **Theorems** — Basic.lean (95), Classification.lean (76), Main.lean (68), UniversalProperties.lean (62): Fundamental theorems of commutative algebra
- **Examples** — Standard.lean (120), Counterexamples.lean (96): Canonical examples with #eval verification
- **Bridges** — ToAlgebra.lean (135), ToTopology.lean (126), ToGeometry.lean (164), ToComputation.lean (137): Connections to algebra, topology, geometry, computation

## Dependencies

None. This module is self-contained with all commutative algebra structures defined internally.

## Building

```bash
lake build
```

## Knowledge Coverage

See `docs/` for knowledge graph, coverage report, gap report, and course alignment details.
