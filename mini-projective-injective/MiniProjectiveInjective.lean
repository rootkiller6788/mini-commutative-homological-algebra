/-
# MiniProjectiveInjective

The projective-injective sub-package -- defines projective, injective,
and flat modules, resolutions, and global dimension.

## Sub-packages
- `Core`         -- isProjective, isInjective, isFlat, resolutions, dimensions
- `Morphisms`    -- Module homomorphisms, isomorphisms, chain equivalences
- `Constructions` -- Direct sums, quotients, submodules, universal
- `Properties`   -- Invariants, Preservation, ClassificationData
- `Theorems`     -- Comparison, Horseshoe, Schanuel, UniversalProperties
- `Examples`     -- Free modules, vector spaces, Counterexamples
- `Bridges`      -- ToAlgebra, ToComputation, ToGeometry, ToTopology
-/

import MiniProjectiveInjective.Core.Basic
import MiniProjectiveInjective.Core.Objects
import MiniProjectiveInjective.Core.Laws
import MiniProjectiveInjective.Morphisms.Hom
import MiniProjectiveInjective.Morphisms.Iso
import MiniProjectiveInjective.Morphisms.Equivalence
import MiniProjectiveInjective.Constructions.Products
import MiniProjectiveInjective.Constructions.Universal
import MiniProjectiveInjective.Constructions.Subobjects
import MiniProjectiveInjective.Constructions.Quotients
import MiniProjectiveInjective.Properties.Invariants
import MiniProjectiveInjective.Properties.Preservation
import MiniProjectiveInjective.Properties.ClassificationData
import MiniProjectiveInjective.Theorems.Basic
import MiniProjectiveInjective.Theorems.UniversalProperties
import MiniProjectiveInjective.Theorems.Classification
import MiniProjectiveInjective.Theorems.Main
import MiniProjectiveInjective.Examples.Standard
import MiniProjectiveInjective.Examples.Counterexamples
import MiniProjectiveInjective.Bridges.ToAlgebra
import MiniProjectiveInjective.Bridges.ToComputation
import MiniProjectiveInjective.Bridges.ToGeometry
import MiniProjectiveInjective.Bridges.ToTopology
