import MiniCommutativeAlgebra
/-!
# Theory Guide: Commutative Algebra

## Introduction

Commutative algebra is the study of commutative rings and their modules. It provides the
algebraic foundation for algebraic geometry and algebraic number theory.

## Ring Theory Fundamentals

A commutative ring is a set equipped with two binary operations (addition and multiplication)
satisfying the usual axioms: addition forms an abelian group, multiplication is associative
and commutative with an identity element, and multiplication distributes over addition.

### Important Classes of Rings

1. **Fields** — Every nonzero element has a multiplicative inverse
2. **PIDs (Principal Ideal Domains)** — Every ideal is principal
3. **UFDs (Unique Factorization Domains)** — Every element has a unique factorization into irreducibles
4. **Dedekind Domains** — Noetherian, integrally closed, Krull dimension 1
5. **DVRs (Discrete Valuation Rings)** — Local PIDs with exactly one nonzero prime ideal
6. **Noetherian Rings** — Ascending chain condition on ideals
7. **Artinian Rings** — Descending chain condition on ideals

### Dimension Theory

The Krull dimension of a ring is the supremum of lengths of chains of prime ideals.
Key results: Krull's principal ideal theorem, dimension formula for polynomial rings.

### Modules

An R-module generalizes the concept of a vector space (where the field is replaced by a ring).
Key concepts: free modules, projective modules, injective modules, flat modules.

### Homological Algebra

Derived functors (Ext, Tor), projective/injective resolutions, global dimension.
Cohen-Macaulay, Gorenstein, and regular rings are characterized by homological properties.

## Connections

- **Algebraic Geometry**: The spectrum of a ring forms an affine scheme
- **Algebraic Topology**: Sheaf cohomology, Grothendieck topologies
- **Computational Algebra**: Groebner bases, primary decomposition
-/
#eval "Theory Guide loaded"
