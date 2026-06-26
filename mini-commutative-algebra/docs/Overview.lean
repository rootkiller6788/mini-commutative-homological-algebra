import MiniCommutativeAlgebra
/-!
# MiniCommutativeAlgebra Overview

This package provides a formalization of commutative algebra in Lean 4.

## Core Concepts

- `CommutativeRing` — the fundamental structure
- `Ideal`, `PrimeIdeal`, `MaximalIdeal` — ideal theory
- `Module` — modules over a commutative ring
- `LocalRing`, `DVR` — local rings and discrete valuation rings

## Key Properties

- `isUFD` — unique factorization domain
- `isPID` — principal ideal domain
- `isDedekindDomain` — Dedekind domain
- `isNoetherian` — Noetherian ring
- `isArtinian` — Artinian ring
- `isCohenMacaulay` — Cohen-Macaulay ring
- `isGorenstein` — Gorenstein ring
- `isRegular` — regular local ring

## Morphisms

- `RingHom` — ring homomorphisms
- `RingIso` — ring isomorphisms
- `ModuleHom` — module homomorphisms

## Theorems

- Going-up and going-down theorems
- Krull's principal ideal theorem
- Hilbert basis theorem
- Nakayama's lemma
- Artin-Rees lemma
- Noether normalization
- Structure theorem for finitely generated modules over PIDs
- Lasker-Noether theorem
- Classification of Dedekind domains and Artinian rings

## Bridges

- To abstract algebra (Hopf algebras, Lie algebras, graded rings)
- To algebraic topology (Spec, Zariski topology, sheaves, schemes)
- To algebraic geometry (varieties, cohomology, intersection theory)
- To computation (Groebner bases, primary decomposition, free resolutions)

See the API reference for detailed documentation of all definitions and theorems.
-/
#eval "MiniCommutativeAlgebra Overview loaded"
