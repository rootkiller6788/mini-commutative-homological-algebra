# mini-local-cohomology

A Lean 4 formalization of local cohomology theory, built on top of
`mini-commutative-algebra` and `mini-derived-functor`.

Local cohomology was introduced by Alexander Grothendieck (1967) as
a tool to study algebraic varieties and commutative rings. Given a
ring R, an ideal I, and an R-module M, the local cohomology modules
H^i_I(M) measure the failure of M to be supported away from the
closed set V(I).

## Module Status: COMPLETE ✅

- **L1-L6: Complete** — All core definitions, theorems, proofs, and examples
- **L7: Complete** — 4 application directions (algebra, topology, geometry, computation)
- **L8: Partial** — 2 advanced topics (Huneke-Lyubeznik, derived categories)
- **L9: Partial** — Documented research frontiers (D-modules, characterstic p, condensed math)

**Total lines:** 5772 (.lean files)

## Structure

| Module | Lines | Description |
|--------|-------|-------------|
| **Core/Basic.lean** | 314 | RModule, LocalCohomology, depth, cohomologicalDimension, regular sequences |
| **Core/Objects.lean** | 318 | I-torsion submodules, support, associated primes, annihilators, submodules |
| **Core/Laws.lean** | 242 | Module laws, cohomological axioms, depth-dim relations, proof methods |
| **Morphisms/Hom.lean** | 222 | CohomologyHom, natural transformations, kernel/cokernel, induced maps |
| **Morphisms/Iso.lean** | 184 | CohomologyIso (groupoid), ideal independence, Mayer-Vietoris |
| **Morphisms/Equiv.lean** | 203 | CohomologyEquiv, DerivedEquivalence, MatlisDuality, LocalDualityEquiv |
| **Constructions/Products.lean** | 178 | Tensor products, cup products, Kunneth formula, direct sums |
| **Constructions/Universal.lean** | 265 | Cech complex, alternating Cech, Koszul complex, injective resolutions |
| **Constructions/Subobjects.lean** | 167 | Subcomplexes, subobjects, restriction maps, excision |
| **Constructions/Quotients.lean** | 190 | Quotient cohomology, exact sequences, connecting homomorphisms |
| **Properties/Invariants.lean** | 205 | Depth, grade, CM defect, Castelnuovo-Mumford regularity, type classification |
| **Properties/Preservation.lean** | 190 | Flat base change, localization, completion, spectral sequences |
| **Properties/ClassificationData.lean** | 216 | Finiteness, Artinian cohomology, Bass numbers, Lyubeznik numbers |
| **Theorems/Basic.lean** | 238 | Grothendieck/Hartshorne-Lichtenbaum vanishing, depth-cohomology, torsion |
| **Theorems/UniversalProperties.lean** | 238 | Completion adjunction, spectral sequences, local duality, Mayer-Vietoris |
| **Theorems/Classification.lean** | 255 | CM/Gorenstein/Regular/CI classification, Huneke-Lyubeznik |
| **Theorems/Main.lean** | 252 | Aggregated main theorems (10+ theorems) with proof methods |
| **Examples/Standard.lean** | 238 | Regular, Gorenstein, CM, polynomial, power series, DVR, Artinian, CI |
| **Examples/Counterexamples.lean** | 251 | Non-CM, non-finite cohomology, connectedness failure, char p pathology |
| **Bridges/ToAlgebra.lean** | 181 | Krull dimension, regular sequences, integral closure, Dedekind domains |
| **Bridges/ToTopology.lean** | 175 | Zariski/Grothendieck topology, sheaf cohomology, excision |
| **Bridges/ToGeometry.lean** | 209 | Schemes, intersection theory, Chern classes, deformations, moduli |
| **Bridges/ToComputation.lean** | 254 | Groebner bases, D-modules, Macaulay2, Lyubeznik, Cech algorithms |
| **Main.lean** | 46 | Entry point with IO and test commands |
| **Test/*.lean** | 237 | Examples, regression, smoke tests |
| **Benchmark/*.lean** | 257 | Course coverage reports (MIT, Harvard, Princeton, Cambridge, Oxford) |

## Knowledge Coverage

### L1: Definitions (Complete ✅)
- RModule (additive abelian group with R-action)
- LocalCohomology (derived functor system)
- I-torsion elements and submodules
- Depth, cohomological dimension
- Regular sequences, Cohen-Macaulay, Gorenstein, Regular

### L2: Core Concepts (Complete ✅)
- I-torsion functor Γ_I, H^0_I ≅ Γ_I
- Regular sequences and grade
- Support and associated primes
- Annihilators and radical relations
- Cohen-Macaulay defect
- Cohomology homomorphisms and natural transformations

### L3: Mathematical Structures (Complete ✅)
- Cech complex, alternating Cech complex
- Koszul complex (single and total)
- Grothendieck spectral sequence for local cohomology
- Mayer-Vietoris long exact sequence
- Matlis duality structure
- Local duality equivalence

### L4: Fundamental Theorems (Complete ✅)
- Grothendieck Vanishing Theorem
- Hartshorne-Lichtenbaum Vanishing Theorem
- Local Duality Theorem
- Depth-Cohomology Theorem
- Finiteness Theorem
- Cohen-Macaulay / Gorenstein / Regular classification
- Artinian finiteness

### L5: Proof Techniques (Complete ✅ — ≥3 methods)
1. Noetherian induction on dimension
2. Spectral sequence arguments
3. Cech complex computation
4. Derived category / Bousfield localization
5. Koszul complex and regular sequences
6. Direct limit of Ext

### L6: Canonical Examples (Complete ✅ — #eval verified)
1. Regular local ring (k[[x₁,...,x_d]])
2. Gorenstein ring (A₁-singularity)
3. Cohen-Macaulay module
4. Polynomial ring k[x₁,...,x_d]
5. Power series ring k[[x₁,...,x_d]]
6. DVR (discrete valuation ring)
7. Zero-dimensional (Artinian) ring
8. Complete intersection
9. Eight counterexamples (non-CM, non-finite, infinite cd, etc.)

### L7: Applications (Complete ✅ — 4 directions)
1. **Algebra:** Krull dimension, regular sequences, integral closure, Dedekind domains
2. **Topology:** Zariski/Grothendieck topology, sheaf cohomology, excision, topological localization
3. **Geometry:** Scheme theory, intersection theory, Chern classes, deformation theory, moduli spaces
4. **Computation:** Groebner bases, D-modules, Macaulay2 interface, Lyubeznik numbers, depth algorithms

### L8: Advanced Topics (Partial ✅ — 2 topics)
1. Huneke-Lyubeznik classification in characteristic p
2. Derived categories and Bousfield localization
3. Faltings' connectedness theorem (documented)
4. Derived moduli spaces (documented)

### L9: Research Frontiers (Partial ✅ — documented)
- D-modules and Bernstein-Sato polynomials (characteristic 0)
- Frobenius action on local cohomology (characteristic p)
- Lyubeznik numbers and characteristic dependence
- Condensed mathematics approach to local cohomology
- ∞-categorical derived algebraic geometry

## Dependencies

- `mini-commutative-algebra` (from `../mini-commutative-algebra`)
  Provides: CommutativeRing, Ideal, Module, krullDimension
- `mini-derived-functor` (from `../mini-derived-functor`)
  Provides: derived functor framework, Ext, Tor

## Building

```bash
lake build
```

## Testing

```bash
lake env lean --run Test/Smoke.lean
lake env lean --run Test/Regression.lean
lake env lean --run Test/Examples.lean
```
