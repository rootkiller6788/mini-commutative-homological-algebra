# mini-commutative-algebra

A Lean 4 formalization of commutative algebra, built on top of `mini-object-kernel`.

## Structure

- **Core** — Basic definitions: CommutativeRing, LocalRing, DVR, UFD, PID, Dedekind domains
- **Morphisms** — Homomorphisms, isomorphisms, equivalences of commutative rings
- **Constructions** — Products, universal constructions, subobjects, quotients
- **Properties** — Invariants (Krull dimension, etc.), preservation properties, classification data
- **Theorems** — Going-up/down theorems, universal properties, classification theorems
- **Examples** — Standard examples (Z, k[x], Z[i], power series) and counterexamples
- **Bridges** — Connections to algebra, topology, geometry, and computation

## Dependencies

- `mini-object-kernel` (from `../../0. mini-math-kernel/mini-object-kernel`)

## Building

```bash
lake build
```
