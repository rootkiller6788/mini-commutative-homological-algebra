# Mini Commutative & Homological Algebra

A collection of **from-scratch Lean 4 implementations** of university-level commutative algebra, homological algebra, and spectral sequences. Each sub-package maps to MIT and other top-tier university courses, building the foundations of commutative and homological algebra from first principles using the Lean 4 proof assistant and kernel libraries.

## Sub-Packages

| Sub-Package | Topics | Key Courses |
|-------------|--------|-------------|
| [mini-commutative-algebra](mini-commutative-algebra/) | Noetherian rings, local rings, primary decomposition, Dedekind domains | MIT 18.705, Harvard Math 221 |
| [mini-homological-algebra](mini-homological-algebra/) | Chain complexes, homology, exact sequences, snake lemma, triangulated categories | MIT 18.905, Cambridge Part III |
| [mini-derived-functor](mini-derived-functor/) | Tor, Ext, derived functors, resolutions, hyperhomology | MIT 18.905, Harvard Math 231a |
| [mini-projective-injective](mini-projective-injective/) | Projective/injective modules, resolutions, global dimension | MIT 18.705, Cambridge Part III |
| [mini-homological-dimensions](mini-homological-dimensions/) | Projective/injective/global dimensions, finitistic dimension, depth | MIT 18.705, Oxford Part C |
| [mini-local-cohomology](mini-local-cohomology/) | Local cohomology, Grothendieck vanishing, Matlis duality | MIT 18.705, Harvard Math 221 |
| [mini-cohen-macaulay](mini-cohen-macaulay/) | Cohen-Macaulay rings, regular sequences, grade, perfection | MIT 18.705, Cambridge Part III |
| [mini-spectral-sequence](mini-spectral-sequence/) | Spectral sequences, filtrations, double complexes, Grothendieck/Leray/Serre | MIT 18.906, Princeton MAT 570 |

## Design Philosophy

- **Zero external dependencies** -- pure Lean 4, only kernel + sibling imports
- **Self-contained sub-packages** -- each with `lakefile.lean`, Core/, Morphisms/, Constructions/, Theorems/
- **Theory-to-code mapping** -- inline `#eval` examples and theorem statements throughout

## Building

```bash
cd mini-commutative-algebra
lake build
lake env lean --run Test/Smoke.lean
```

Requires **Lean 4** and **Lake**.

## Project Structure

```
5. mini-commutative-homological-algebra/
├── mini-commutative-algebra/      # Commutative rings, Noetherian, primary decomposition
├── mini-homological-algebra/      # Chain complexes, homology, triangulated categories
├── mini-derived-functor/          # Tor, Ext, derived functors, hyperhomology
├── mini-projective-injective/     # Projective/injective modules, global dimension
├── mini-homological-dimensions/   # Homological dimensions, depth, finitistic dimension
├── mini-local-cohomology/         # Local cohomology, Grothendieck vanishing, Matlis duality
├── mini-cohen-macaulay/           # Cohen-Macaulay rings, regular sequences, perfection
└── mini-spectral-sequence/        # Spectral sequences, double complexes, Serre/Leray
```

## License

MIT
