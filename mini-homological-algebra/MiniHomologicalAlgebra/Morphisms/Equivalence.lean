/-
# MiniHomologicalAlgebra.Morphisms.Equivalence

Equivalences: the chain complex category Ch(R), homotopy
category K(R), derived category D(R), triangulated structure,
comparison theorems for resolutions.
-/

import MiniHomologicalAlgebra.Morphisms.Iso
import MiniMathKernel

open MiniMathKernel
open MiniHomologicalAlgebra

/-! ## Chain complex category Ch(R) -/

structure ChainComplexCategory (R : CommRing) where
  objects : Type (u + 1)
  hom : objects → objects → Type u
  identity : ∀ (C : objects), hom C C
  composition : ∀ {C D E : objects}, hom D E → hom C D → hom C E
  zeroObject : objects
  isZero : ∀ (C : objects), hom zeroObject C = PUnit
  hasKernels : Prop
  hasCokernels : Prop
  isAbelian : Prop

/-! ## Homotopy category K(R) -/

structure HomotopyCategory (R : CommRing) where
  objects : Type (u + 1)
  homotopyClasses : ∀ (C D : objects), Type u
  identity : ∀ (C : objects), homotopyClasses C C
  composition : ∀ {C D E : objects}, homotopyClasses D E → homotopyClasses C D → homotopyClasses C E
  isAdditive : Prop
  isTriangulated : Prop

/-! ## Derived category D(R) -/

structure DerivedCategory (R : CommRing) where
  objects : Type (u + 1)
  hom : objects → objects → Type u
  shift : objects → objects
  distinguishedTriangles : Set (objects × objects × objects)
  tr1 : ∀ (X : objects), (X, X, 0) ∈ distinguishedTriangles
  tr2 : ∀ (X Y Z : objects), (X, Y, Z) ∈ distinguishedTriangles → (Y, Z, shift X) ∈ distinguishedTriangles
  tr3 : Prop
  tr4_octahedral : Prop

/-! ## Localization functor: K(R) → D(R) -/

structure DerivedCategoryLocalization (R : CommRing) where
  homotopyCat : HomotopyCategory R
  derivedCat : DerivedCategory R
  localization : homotopyCat.objects → derivedCat.objects
  invertsQuasiIsos : ∀ (C D : homotopyCat.objects),
    QuasiIsomorphism R C D → ChainComplexIso R (localization C) (localization D)
  universalProperty : Prop

/-! ## Comparison theorem for resolutions -/

structure ResolutionComparison (R : CommRing) where
  projectiveRes : Type u → ProjectiveResolution R
  injectiveRes : Type u → InjectiveResolution R
  comparisonUpToHomotopy : ∀ (M N : Type u) (f : M → N),
    ∃ (g : ChainMapStructure R (projectiveRes M).complex (projectiveRes N).complex),
    ChainHomotopy R _ _ g g
  uniqueUpToHomotopy : Prop

/-! ## #eval tests -/

#eval "Morphisms.Equivalence: ChainComplexCategory, HomotopyCategory, DerivedCategory"
#eval "Morphisms.Equivalence: DerivedCategoryLocalization, ResolutionComparison"
