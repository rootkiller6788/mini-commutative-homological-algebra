/-
# MiniLocalCohomology

Local cohomology theory — depth, cohomological dimension, Grothendieck vanishing,
Hartshorne-Lichtenbaum theorem, and local duality.

## Sub-packages
- `Core`         — LocalCohomologyModule, localCohomology, depth, cohomologicalDimension
- `Morphisms`    — Hom, Iso, Equiv of local cohomology modules
- `Constructions` — Tensor products, universal constructions, subobjects, quotients
- `Properties`   — Invariants, Preservation, ClassificationData
- `Theorems`     — GrothendieckVanishing, HartshorneLichtenbaum, LocalDuality, Main
- `Examples`     — Standard (regular rings, Gorenstein rings), Counterexamples
- `Bridges`      — ToAlgebra, ToTopology, ToGeometry, ToComputation
-/

import MiniLocalCohomology.Core.Basic
import MiniLocalCohomology.Core.Objects
import MiniLocalCohomology.Core.Laws
import MiniLocalCohomology.Morphisms.Hom
import MiniLocalCohomology.Morphisms.Iso
import MiniLocalCohomology.Morphisms.Equiv
import MiniLocalCohomology.Constructions.Products
import MiniLocalCohomology.Constructions.Universal
import MiniLocalCohomology.Constructions.Subobjects
import MiniLocalCohomology.Constructions.Quotients
import MiniLocalCohomology.Properties.Invariants
import MiniLocalCohomology.Properties.Preservation
import MiniLocalCohomology.Properties.ClassificationData
import MiniLocalCohomology.Theorems.Basic
import MiniLocalCohomology.Theorems.UniversalProperties
import MiniLocalCohomology.Theorems.Classification
import MiniLocalCohomology.Theorems.Main
import MiniLocalCohomology.Examples.Standard
import MiniLocalCohomology.Examples.Counterexamples
import MiniLocalCohomology.Bridges.ToAlgebra
import MiniLocalCohomology.Bridges.ToTopology
import MiniLocalCohomology.Bridges.ToGeometry
import MiniLocalCohomology.Bridges.ToComputation
