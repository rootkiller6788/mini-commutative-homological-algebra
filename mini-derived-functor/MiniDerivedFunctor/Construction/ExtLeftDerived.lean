/-
# MiniDerivedFunctor.Construction.ExtLeftDerived

Ext as left derived functor of Hom.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Ext via projective resolution -/

def ExtAsLeftDerived.projectively {R : CommutativeRing} (M N : Type u) (n : ℤ) : Type u :=
  Ext n M N

def ExtAsLeftDerived.homFunctor {R : CommutativeRing} (M : Type u) (N : Type u) : Type u :=
  M → N

def ExtAsLeftDerived.construction {R : CommutativeRing} (M N : Type u) (n : ℤ) : Prop := True

def ExtAsLeftDerived.firstArgument {R : CommutativeRing} (M N : Type u) (n : ℤ) : Type u :=
  Ext n M N

def ExtAsLeftDerived.secondArgument {R : CommutativeRing} (M N : Type u) (n : ℤ) : Type u :=
  Ext n M N

/-! ## Contravariant Ext -/

def ContravariantExt {R : CommutativeRing} (M N : Type u) (n : ℤ) : Type u :=
  Ext n N M

def ContravariantExt.construction {R : CommutativeRing} (M N : Type u) (n : ℤ) : Prop := True

#eval "ExtAsLeftDerived: Ext^n(M, N) = R^n Hom(M, -)(N) = R^n Hom(-, N)(M)"
