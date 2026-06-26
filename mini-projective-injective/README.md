# MiniProjectiveInjective

The projective-injective sub-package of mini-everything-math.

Defines projective, injective, and flat modules, their resolutions,
and fundamental homological invariants including projective dimension,
injective dimension, and global dimension.

## Structure

- `Core/` -- Projective, injective, flat definitions, resolutions, dimensions
- `Morphisms/` -- Homomorphisms, isomorphisms, chain equivalences
- `Constructions/` -- Direct sums, quotients, submodules, universal properties
- `Properties/` -- Invariants, preservation, classification data
- `Theorems/` -- Comparison theorem, horseshoe lemma, Schanuel's lemma
- `Examples/` -- Free modules, vector spaces, counterexamples
- `Bridges/` -- To algebra, computation, geometry, topology

## Dependencies

- `mini-commutative-algebra` -- Commutative algebra structures
- `mini-homological-algebra` -- Homological algebra structures

## Usage

```bash
lake build
lake env lean --run Main.lean
```
