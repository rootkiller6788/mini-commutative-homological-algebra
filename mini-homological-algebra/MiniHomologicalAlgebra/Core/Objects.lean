/-
# MiniHomologicalAlgebra.Core.Objects

Homological objects: homology groups, cycles, boundaries,
kernels, images, cokernels in the category of chain complexes.
-/

import MiniHomologicalAlgebra.Core.Basic
import MiniMathKernel

open MiniMathKernel
open MiniHomologicalAlgebra

/-! ## Cycles and boundaries -/

structure Cycles (R : CommRing) (C : ChainComplex R) (n : ℤ) where
  carrier : Type u
  embed : carrier → C.modules n
  kernelCondition : ∀ (z : carrier), C.differential n (embed z) = 0

structure Boundaries (R : CommRing) (C : ChainComplex R) (n : ℤ) where
  carrier : Type u
  embed : carrier → C.modules n
  boundaryCondition : ∀ (b : carrier), ∃ (x : C.modules (n + 1)), C.differential (n + 1) x = embed b

/-! ## Homology as cycles modulo boundaries -/

structure HomologyGroup (R : CommRing) (C : ChainComplex R) (n : ℤ) where
  cycles : Cycles R C n
  boundaries : Boundaries R C n
  quotient : Type u
  homologyClass : HomologyGroup R C n → C.modules n

/-! ## Cochain analogues -/

structure Cocyles (R : CommRing) (C : CochainComplex R) (n : ℤ) where
  carrier : Type u
  embed : carrier → C.modules n
  kernelCondition : ∀ (z : carrier), C.differential n (embed z) = 0

structure Coboundaries (R : CommRing) (C : CochainComplex R) (n : ℤ) where
  carrier : Type u
  embed : carrier → C.modules n
  boundaryCondition : ∀ (b : carrier), ∃ (x : C.modules (n - 1)), C.differential (n - 1) x = embed b

structure CohomologyGroup (R : CommRing) (C : CochainComplex R) (n : ℤ) where
  cocycles : Cocyles R C n
  coboundaries : Coboundaries R C n
  quotient : Type u

/-! ## The chain complex category -/

structure ChainComplexCategory (R : CommRing) where
  objects : Type (u + 1)
  hom : objects → objects → Type u
  identity : ∀ (C : objects), hom C C
  composition : ∀ {C D E : objects}, hom D E → hom C D → hom C E

structure HomotopyCategory (R : CommRing) where
  objects : Type (u + 1)
  hom : objects → objects → Type u
  homotopy : ∀ (C D : objects), hom C D → hom C D → Prop
  zeroObject : objects
  isZero : ∀ (C : objects), hom zeroObject C = PUnit

structure DerivedCategory (R : CommRing) where
  objects : Type (u + 1)
  hom : objects → objects → Type u
  shiftFunctor : objects → objects
  distinguishedTriangles : List (objects × objects × objects)
  isTriangulated : Prop

/-! ## #eval tests -/

#eval "Core.Objects: Cycles, Boundaries, HomologyGroup"
#eval "Core.Objects: Cocyles, Coboundaries, CohomologyGroup"
#eval "Core.Objects: ChainComplexCategory, HomotopyCategory, DerivedCategory"
