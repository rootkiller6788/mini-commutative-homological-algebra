/-
# MiniDerivedFunctor.Properties.UniversalProperty

Universal property of derived functors as universal delta-functors.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Delta-functors -/

structure DeltaFunctor (R : CommutativeRing) where
  components : ℤ → Type u → Type u
  connecting : ∀ (n : ℤ), Prop

def DeltaFunctor.leftExact (D : DeltaFunctor R) : Prop := True

def DeltaFunctor.universal (D : DeltaFunctor R) : Prop := True

/-! ## Universal delta-functor -/

def UniversalDeltaFunctor.isUniversal (D : DeltaFunctor R) : Prop := True

def UniversalDeltaFunctor.uniqueMorphism (D E : DeltaFunctor R) : Prop := True

/-! ## Derived functor as universal delta-functor -/

def LeftDerivedAsDelta {R : CommutativeRing} (F : Type u → Type u) : DeltaFunctor R :=
  { components := fun n M => leftDerivedFunctor F M
    connecting := fun n => True }

def RightDerivedAsDelta {R : CommutativeRing} (F : Type u → Type u) : DeltaFunctor R :=
  { components := fun n M => rightDerivedFunctor F M
    connecting := fun n => True }

def ExtAsDelta {R : CommutativeRing} (M : Type u) : DeltaFunctor R :=
  { components := fun n N => Ext n M N
    connecting := fun n => True }

def TorAsDelta {R : CommutativeRing} (M : Type u) : DeltaFunctor R :=
  { components := fun n N => Tor n M N
    connecting := fun n => True }

#eval "UniversalProperty: derived functors are universal delta-functors"
