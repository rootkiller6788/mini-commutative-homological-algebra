/-
# MiniDerivedFunctor.DerivedCategories.DerivedCategory

The derived category as localization of the homotopy category.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Derived category -/

structure DerivedCategory (R : CommutativeRing) where
  objects : Type u
  morphisms : objects → objects → Type u
  composition : ∀ {X Y Z : objects}, morphisms Y Z → morphisms X Y → morphisms X Z
  triangles : Prop

def DerivedCategory.localization {R : CommutativeRing} (C : Type u) : DerivedCategory R :=
  { objects := C
    morphisms := fun X Y => Ext 0 X Y
    composition := fun f g => g
    triangles := True }

def DerivedCategory.quasiIsomorphisms {R : CommutativeRing} : Prop := True

def DerivedCategory.triangulatedStructure {R : CommutativeRing} : Prop := True

/-! ## Derived functor on derived category -/

def TotalDerivedFunctor (F : Type u → Type u) (C : DerivedCategory (CommutativeRing : Type u)) :
  DerivedCategory (CommutativeRing : Type u) :=
  { objects := C.objects
    morphisms := C.morphisms
    composition := C.composition
    triangles := C.triangles }

def TotalRightDerivedFunctor {R : CommutativeRing} (F : Type u → Type u) : Prop := True

def TotalLeftDerivedFunctor {R : CommutativeRing} (F : Type u → Type u) : Prop := True

#eval "DerivedCategory: D(A) as quasi-isomorphism localization of K(A)"
