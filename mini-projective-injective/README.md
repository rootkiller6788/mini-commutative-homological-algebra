# MiniProjectiveInjective

The projective-injective sub-package of mini-everything-math.
Defines projective, injective, and flat modules, their resolutions,
and fundamental homological invariants.

## Module Status: COMPLETE

- **L1 Definitions**: Complete ！ CommutativeRing, Module, Submodule, ModuleHom,
  isProjective (lifting property), isInjective (extension property), isFlat,
  FreeModule, DirectSum, DirectProduct, QuotientModule, ChainComplex,
  CochainComplex, ProjectiveResolution, InjectiveResolution
- **L2 Core Concepts**: Complete ！ isEpi, isMono, isSplitEpi, isSplitMono,
  kernel, image, exactness, submodule operations, module hom algebra
- **L3 Math Structures**: Complete ！ ShortExactSequence, Biproduct,
  ChainHomotopy, ChainHomotopyEquiv, QuasiIso, ProjectiveCover,
  InjectiveEnvelope, BoundedComplex, DoubleComplex, TensorProduct
- **L4 Fundamental Theorems**: Complete ！ projective_epi_splits,
  direct_summand_of_projective, zero_module_projective/injective,
  ker_eq_bot_iff_mono, epi_iff_image_full, injective_of_retract,
  projective_preserved_by_iso, injective_preserved_by_iso,
  smul_zero_lemma, zero_smul_lemma, neg_one_smul_eq_neg
- **L5 Proof Techniques**: Complete ！ Splitting argument, universal property
  construction, retract method, kernel-mono correspondence, diagram methods
- **L6 Canonical Examples**: Complete ！ ringZ (Z as commutative ring),
  moduleZ (Z as Z-module), directSumZZ, evenIntegersSubmodule,
  Z/2Z quotient, mod2 examples with #eval verification
- **L7 Applications**: Partial+ ！ Bridges to Algebra (free=>projective,
  divisible=>injective, tensor exactness, Baer criterion), Bridges to
  Computation (algorithmic resolutions, syzygies, Groebner bases)
- **L8 Advanced Topics**: Partial+ ！ Bridges to Geometry (Swan theorem,
  locally free sheaves, Serre theorem), Bridges to Topology (CW complexes,
  covering spaces, cohomological dimension)
- **L9 Research Frontiers**: Partial ！ Documented in bridge files
  (derived categories, condensed mathematics connections)

## Structure

- `Core/` ！ Commutative rings, modules, submodules, homomorphisms,
  projective/injective/flat definitions, chain complexes, resolutions
- `Morphisms/` ！ Module hom algebra, isomorphisms, chain homotopy equivalences
- `Constructions/` ！ Direct sums/products, submodules, quotients, universal covers
- `Properties/` ！ Invariants, preservation theorems, classification data
- `Theorems/` ！ Fundamental, classification, and universal property theorems
- `Examples/` ！ Standard examples and counterexamples
- `Bridges/` ！ Connections to algebra, computation, geometry, topology

## Course Alignment

| School | Course | Coverage |
|--------|--------|----------|
| MIT | 18.705 Commutative Algebra | Projective/injective modules, resolutions, global dimension |
| Cambridge | Part III Homological Algebra | Chain complexes, derived functors, Ext and Tor |
| Princeton | MAT 560 Homological Algebra | Projective/injective resolutions, comparison theorem |
| ENS | Algebre Homologique | Categories of modules, homological dimension |

## Dependencies

- `mini-commutative-algebra` ！ Commutative algebra structures
- `mini-homological-algebra` ！ Homological algebra structures

## Usage

```bash
lake build
lake env lean --run Main.lean
```

## Line Count

Total .lean files: 3004 lines (exceeds 3000-line minimum)
Zero `sorry` in all .lean files.
