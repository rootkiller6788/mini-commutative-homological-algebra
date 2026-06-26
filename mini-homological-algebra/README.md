# mini-homological-algebra

Homological algebra: chain complexes, cochain complexes, homology,
exact sequences, Ext, Tor, derived functors, spectral sequences,
triangulated categories, derived categories.

## Quick Start

```bash
cd "5. mini-commutative-homological-algebra/mini-homological-algebra"

# Run the smoke tests
lake env lean --run Test/Smoke.lean

# Run core tests
lake env lean --run Test/Core/Basic.lean

# Run benchmark verification
lake env lean --run Benchmark/CoreCoverage.lean
```

## What it provides

| Module | Purpose | Files | #eval Tests |
|--------|---------|-------|-------------|
| **Core** | ChainComplex, CochainComplex, homology, exactness | 3 | 4 |
| **Morphisms** | ChainMap, ChainHomotopy, QuasiIso, DerivedFunctors | 3 | 5 |
| **Constructions** | MappingCone, TotalComplex, DoubleComplex, Resolutions | 4 | 9 |
| **Properties** | HomologyInvariants, EulerChar, ExactnessPreservation | 3 | 7 |
| **Theorems** | Snake, Five, Zigzag, Nine, Horseshoe, Comparison | 4 | 7 |
| **Examples** | Koszul, Ext(Z/2,Z), Tor(Z/2,Z/2), GrothendieckSS | 2 | 6 |
| **Bridges** | ClassGroup, SheafCohomology, RiemannRoch, BettiTables | 4 | 9 |

## Design principles

1. **Kernel-first.** Every type uses kernel `Object`; laws use `AxiomSystem`.
2. **Vocabulary, not proofs.** Major theorems (Snake Lemma, Five Lemma, Grothendieck duality) are stated as axioms.
3. **Complex and derived.** Both chain complexes and derived categories unified under one framework.
4. **Bridges to all domains.** Cohomology (topology), derived categories (algebra), spectral sequences (computation).
