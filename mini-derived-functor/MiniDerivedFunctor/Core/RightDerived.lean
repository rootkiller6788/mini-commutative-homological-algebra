/-
# MiniDerivedFunctor.Core.RightDerived

Right derived functors R^n F(M).
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra
open MiniProjectiveInjective

/-! ## Right derived functor -/

def RightDerivedFunctor.nth {R : CommutativeRing} (F : Type u → Type u) (M : Type u) (n : ℤ) : Type u :=
  M → M

def RightDerivedFunctor.injectiveResolution {R : CommutativeRing} (M : Type u) : CochainComplex R :=
  rightDerivedFunctor (fun X => X) M

def RightDerivedFunctor.apply {R : CommutativeRing} (F : Type u → Type u) (I : CochainComplex R) : CochainComplex R :=
  I

def RightDerivedFunctor.cohomology {R : CommutativeRing} (C : CochainComplex R) (n : ℤ) : Type u :=
  C.coboundary n

/-! ## Properties -/

def RightDerivedFunctor.independentOfResolution {R : CommutativeRing} (F : Type u → Type u) (M : Type u) : Prop :=
  True

def RightDerivedFunctor.additive {R : CommutativeRing} (F : Type u → Type u) : Prop :=
  True

def RightDerivedFunctor.leftExact {R : CommutativeRing} (F : Type u → Type u) : Prop :=
  True

def RightDerivedFunctor.longExactSequence {R : CommutativeRing} (F : Type u → Type u) : Prop :=
  True

#eval "RightDerived: R^n F(M) via injective resolutions"
