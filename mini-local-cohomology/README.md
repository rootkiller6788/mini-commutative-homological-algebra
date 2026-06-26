# mini-local-cohomology

A Lean 4 formalization of local cohomology theory, built on top of `mini-commutative-algebra` and `mini-derived-functor`.

## Structure

- **Core** — Basic definitions: LocalCohomologyModule, localCohomology, depth, cohomological dimension
- **Morphisms** — Homomorphisms, isomorphisms, equivalences of local cohomology modules
- **Constructions** — Products, universal constructions, subobjects, quotients
- **Properties** — Invariants (depth, dimension), preservation properties, classification data
- **Theorems** — Grothendieck Vanishing, Hartshorne-Lichtenbaum, Local Duality, fundamental theorems
- **Examples** — Standard examples (regular rings, Gorenstein rings, Cohen-Macaulay) and counterexamples
- **Bridges** — Connections to algebra, topology, geometry, and computation

## Dependencies

- `mini-commutative-algebra` (from `../mini-commutative-algebra`)
- `mini-derived-functor` (from `../mini-derived-functor`)

## Building

```bash
lake build
```
