import MiniCommutativeAlgebra
/-!
# API Reference

## Core.Basic

- `CommutativeRing` — Commutative ring structure with carrier, operations, and axioms
- `LocalRing` — Local ring (extends CommutativeRing) with unique maximal ideal
- `DVR` — Discrete valuation ring with valuation map
- `isUFD`, `isPID`, `isDedekindDomain`, `isIntegrallyClosed` — ring properties
- `krullDimension` — Krull dimension of a ring
- `goingUpTheorem`, `goingDownTheorem` — Cohen-Seidenberg theorems

## Core.Objects

- `Module` — R-module over a commutative ring
- `Ideal` — Ideal of a commutative ring
- `PrimeIdeal`, `MaximalIdeal` — Special ideal types
- `Field` — Field (extends CommutativeRing with multiplicative inverses)
- `PolynomialRing`, `PowerSeriesRing` — Polynomial and power series rings
- `FractionField` — Field of fractions
- `zeroIdeal`, `unitIdeal` — Canonical ideals

## Core.Laws

- Basic ring identities: commutativity, associativity, distributivity
- `ring_zero_unique`, `ring_one_unique` — Uniqueness of zero and one
- `mul_zero`, `zero_mul`, `neg_mul`, `mul_neg`, `neg_mul_neg` — Derived laws

## Morphisms.Hom

- `RingHom` — Ring homomorphism
- `RingMonic`, `RingEpic` — Monomorphisms and epimorphisms
- `ModuleHom` — Module homomorphism
- `IdealHom` — Ideal homomorphism
- `RingHom.id`, `RingHom.comp` — Identity and composition

## Morphisms.Iso

- `RingIso` — Ring isomorphism with inverse
- `ModuleIso` — Module isomorphism
- `RingIso.id`, `RingIso.symm`, `RingIso.trans` — Iso operations
- `isomorphismTheorem1`, `isomorphismTheorem2` — Isomorphism theorems
- `Localization` — Ring localization

## Morphisms.Equiv

- `RingEquiv` — Type alias for RingIso
- `ringsIsomorphic` — Existential iso proposition
- `isomorphicIsEquivalence` — Isomorphism is an equivalence relation
- `NaturalIsomorphism`, `AdjointPair`, `MoritaEquivalence` — Categorical concepts

## Constructions.Products

- `RingProduct`, `ProductRing` — Product of rings
- `productProj₁`, `productProj₂` — Projection maps
- `productUniversalProperty` — Universal property of products
- `TensorProduct` — Tensor product of modules

## Properties.Invariants

- Various ring invariants: Krull dim, depth, global dimension, etc.

## Theorems

- Multiple theorem files covering universal properties, classification, and main results
-/
#eval "API Reference loaded"
