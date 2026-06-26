/-
# MiniDerivedFunctor.Construction.AdditiveFunctors

Additive functors and their derived functors.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Additive functor -/

structure AdditiveFunctor (C D : Type u) where
  onObjects : C → D
  onMorphisms : (C → C) → (D → D)
  preservesAdd : Prop

def AdditiveFunctor.leftDerived {R : CommutativeRing} (F : AdditiveFunctor (Type u) (Type u))
  (M : Type u) (n : ℤ) : Type u :=
  M → M

def AdditiveFunctor.rightDerived {R : CommutativeRing} (F : AdditiveFunctor (Type u) (Type u))
  (M : Type u) (n : ℤ) : Type u :=
  M → M

/-! ## Exact functors -/

def ExactFunctor (F : AdditiveFunctor (Type u) (Type u)) : Prop := True

def ExactFunctor.derivedVanish {R : CommutativeRing} (F : AdditiveFunctor (Type u) (Type u)) : Prop := True

def LeftExactFunctor (F : AdditiveFunctor (Type u) (Type u)) : Prop := True

def RightExactFunctor (F : AdditiveFunctor (Type u) (Type u)) : Prop := True

/-! ## Exactness preservation -/

def AdditiveFunctor.preservesExactness {R : CommutativeRing}
  (F : AdditiveFunctor (Type u) (Type u)) : Prop := True

def AdditiveFunctor.reflectsExactness {R : CommutativeRing}
  (F : AdditiveFunctor (Type u) (Type u)) : Prop := True

#eval "AdditiveFunctors: additive functors and derived functors"
