MiniProjectiveInjective Architecture
====================================

Package: mini-projective-injective
Library: MiniProjectiveInjective
Namespace: MiniProjectiveInjective

Dependencies:
  - mini-commutative-algebra (CommutativeRing, ideal structures)
  - mini-homological-algebra (ChainComplex, CochainComplex, homology)

Core:
  Basic.lean    -- isProjective, isInjective, isFlat, resolutions, dimensions
  Objects.lean  -- ProjectiveModule, InjectiveModule, FlatModule instances
  Laws.lean     -- Lifting, extension, flatness axioms (stub)

Morphisms:
  Hom.lean         -- ModuleHom, ChainMap, CochainMap
  Iso.lean         -- ModuleIso, ChainIso
  Equivalence.lean -- ChainHomotopy, ChainHomotopyEquiv, QuasiIso

Constructions:
  Products.lean    -- DirectSum, DirectProduct
  Universal.lean   -- Universal properties of projective/injective objects (stub)
  Subobjects.lean  -- Direct summands, submodule properties (stub)
  Quotients.lean   -- Quotient module properties (stub)

Properties:
  Invariants.lean         -- Projective/injective/flat dimension (stub)
  Preservation.lean       -- Property preservation under operations (stub)
  ClassificationData.lean -- Classification data (stub)

Theorems:
  Basic.lean              -- Fundamental theorems (stub)
  UniversalProperties.lean -- Comparison, universal properties of resolutions (stub)
  Classification.lean      -- Classification results (stub)
  Main.lean               -- Aggregated main results (stub)

Examples:
  Standard.lean        -- Vector spaces, Z-modules, polynomial rings
  Counterexamples.lean -- Non-projective, non-injective, non-flat modules (stub)

Bridges:
  ToAlgebra.lean      -- Projective/injective theory to algebra
  ToComputation.lean  -- To computational methods
  ToGeometry.lean     -- To algebraic geometry (vector bundles)
  ToTopology.lean     -- To topology (Swan duality)

Total .lean modules: 23
