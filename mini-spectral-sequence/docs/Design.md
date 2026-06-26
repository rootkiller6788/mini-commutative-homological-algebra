# MiniSpectralSequence Design Notes

## Architecture

- **Core/Basic.lean** — `SpectralSequence` type and main spectral sequence definitions
- **Core/Objects.lean** — page objects and indexing
- **Core/Laws.lean** — structural laws (differential, cohomology, functoriality)
- **Morphisms/** — `Hom`, `Iso`, `Equivalence` of spectral sequences
- **Constructions/** — `FilteredComplex`, `ExactCouple`, `TensorProduct`, `DoubleComplex`
- **Properties/** — `Convergence`, `Collapse` (edge homomorphisms), `Degeneration`
- **Theorems/** — `Grothendieck`, `Leray`, `Serre`, `Adams`
- **Examples/** — concrete computations for each theorem
- **Bridges/** — connections to other mini-packages

## Design Principles

- Representation-independent: `SpectralSequence.pages` uses a type family
- The differential on page r satisfies d_r^2 = 0
- Page E_{r+1} is the cohomology of (E_r, d_r)
- Convergence and naturality constraints
- Exact couples as the modern formulation
