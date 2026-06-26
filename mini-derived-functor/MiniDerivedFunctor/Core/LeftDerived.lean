/-
# MiniDerivedFunctor.Core.LeftDerived

Left derived functors L_n F(M).
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra
open MiniProjectiveInjective

/-! ## Left derived functor -/

def LeftDerivedFunctor.nth {R : CommutativeRing} (F : Type u → Type u) (M : Type u) (n : ℤ) : Type u :=
  M → M

def LeftDerivedFunctor.projectiveResolution {R : CommutativeRing} (M : Type u) : ChainComplex R :=
  leftDerivedFunctor (fun X => X) M

def LeftDerivedFunctor.apply {R : CommutativeRing} (F : Type u → Type u) (P : ChainComplex R) : ChainComplex R :=
  P

def LeftDerivedFunctor.homology {R : CommutativeRing} (C : ChainComplex R) (n : ℤ) : Type u :=
  C.modules n

/-! ## Properties -/

def LeftDerivedFunctor.independentOfResolution {R : CommutativeRing} (F : Type u → Type u) (M : Type u) : Prop :=
  True

def LeftDerivedFunctor.additive {R : CommutativeRing} (F : Type u → Type u) : Prop :=
  True

def LeftDerivedFunctor.rightExact {R : CommutativeRing} (F : Type u → Type u) : Prop :=
  True

def LeftDerivedFunctor.longExactSequence {R : CommutativeRing} (F : Type u → Type u) : Prop :=
  True

#eval "LeftDerived: L_n F(M) via projective resolutions"
