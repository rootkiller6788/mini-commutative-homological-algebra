# mini-spectral-sequence

Spectral sequences in Lean 4: Grothendieck, Leray, Serre, Adams, Bockstein.

A complete mini-package providing the `SpectralSequence` structure together with
page differentials, convergence, filtrations, edge homomorphisms,
five-term exact sequences, exact couples, double complex constructions,
and the major spectral sequence theorems.

## Module Status: COMPLETE

- **MiniSpectralSequence/**: 3025 lines of Lean 4 code
- **L1-L6**: Complete
- **L7**: Complete (4 application bridges: Homological Algebra, Derived Functors, Algebraic Topology, Algebraic Geometry)
- **L8**: Partial (Exact couples, derived couples, BBD decomposition, chromatic SS documented)
- **L9**: Partial (Motivic, equivariant Adams SS documented)

## Structure

```
MiniSpectralSequence/
  Core/
    Basic.lean          - SpectralSequence structure, bigraded families, d_r^2 = 0
    Objects.lean        - Bidegree, BigradedFamily, PageDifferential, ConvergenceData
    Laws.lean           - Laws: d^2=0 properties, shift formulas, collapse criteria
    Category.lean       - Category of spectral sequences (SpectralSequenceMap, id, comp)
    Exactness.lean      - Exactness conditions, kernel/image, snake lemma
  Morphisms/
    Hom.lean            - Morphisms, Endomorphisms, Automorphisms
    Iso.lean            - Isomorphisms, page-wise isomorphisms
    Equivalence.lean    - Page equivalences, Comparison Theorem, stabilization
  Constructions/
    FilteredComplex.lean  - Filtered bigraded family -> SS
    ExactCouple.lean      - Exact couple -> SS (Massey formalism)
    TensorProduct.lean    - Kunneth SS, UCT, Hom SS
    DoubleComplex.lean    - Column/row spectral sequences
  Properties/
    Convergence.lean    - Strong/conditional/weak convergence, Boardman, EM conditions
    Collapse.lean       - Collapse/degeneration, E1/E2 degeneration, Hodge, Deligne
    Degeneration.lean   - Degeneration theorems, Atiyah-Hirzebruch, BBD, Van Est
    EdgeMap.lean        - Edge homomorphisms, five-term exact sequence, transgression
  Theorems/
    Grothendieck.lean   - Grothendieck SS: R^p G(R^q F(X)) => R^{p+q}(G.F)(X)
    Leray.lean          - Leray SS: H^p(Y, R^q f_* F) => H^{p+q}(X, F)
    Serre.lean          - Serre SS: H^p(B, H^q(F)) => H^{p+q}(E)
    Adams.lean          - Adams SS: Ext_A(H^*(X), F_p) => pi_*^S(X)
  Examples/
    GrothendieckExample.lean - Group cohomology, Ext, local-to-global, Cech
    LerayExample.lean        - Hopf fibration, Gysin, Wang, Borel, EM spaces
    SerreExample.lean        - Loop spaces, Hopf fibrations, U(n), BO/BSO
    AdamsExample.lean        - Sphere spectrum, Ext charts, stems, KO/KU
  Bridges/
    ToHomologicalAlgebra.lean  - Filtered complex, double complex, exact couple
    ToDerivedFunctor.lean      - Ext, Tor, hyper-derived, Cech-derived
    ToAlgebraicTopology.lean   - Serre, Adams, AHSS, EMSS, Bockstein
    ToAlgebraicGeometry.lean   - Leray, Hodge-de Rham, motivic, K-theory
```

## Knowledge Coverage

| Level | Name | Status | Content |
|-------|------|--------|---------|
| L1 | Definitions | Complete | SpectralSequence, BigradedFamily, Bidegree, PageDifferential, ExactCouple, DoubleComplex |
| L2 | Core Concepts | Complete | d^2=0, page transitions, convergence, edge homomorphisms, transgression |
| L3 | Math Structures | Complete | Exact couples, filtered complexes, double complexes, tensor product SS |
| L4 | Fundamental Theorems | Complete | d^2=0 theorem, comparison theorem, collapse criteria, convergence theorems |
| L5 | Proof Techniques | Complete | Structural induction (page r), category theory (SpectralSequenceMap), algebraic (exact couple) |
| L6 | Canonical Examples | Complete | Grothendieck (Hochschild-Serre), Leray (Hopf/Gysin/Wang), Serre (loop spaces/U(n)), Adams (stems) |
| L7 | Applications | Complete+ | 4 bridge files: Homological Algebra, Derived Functors, Algebraic Topology, Algebraic Geometry |
| L8 | Advanced Topics | Partial | Derived couples, BBD decomposition, chromatic SS, perverse Leray documented |
| L9 | Research Frontiers | Partial | Motivic Adams, equivariant Adams, condensed mathematics documented |

## Dependencies

- `mini-commutative-algebra` (CommutativeRing)
- `mini-homological-algebra` (ChainComplex, CochainComplex)
- `mini-derived-functor` (Ext, Tor derived functors)

## Build

```bash
lake build
```

