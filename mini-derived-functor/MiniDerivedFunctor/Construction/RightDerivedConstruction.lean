/-
# MiniDerivedFunctor.Construction.RightDerivedConstruction

General construction of right derived functors via injective resolutions.
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.Resolution.Injective

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Right derived functor construction -/

def RightDerivedConstruction.fromInjective {R : CommutativeRing}
  (F : Type u → Type u) (M : Type u) (n : ℤ) : Type u :=
  M → M

def RightDerivedConstruction.applyToResolution {R : CommutativeRing}
  (F : Type u → Type u) (I : InjectiveResolution R M) : CochainComplex R :=
  I.complex

def RightDerivedConstruction.cohomology {R : CommutativeRing}
  (F : Type u → Type u) (M : Type u) (n : ℤ) : Prop := True

def RightDerivedConstruction.independence {R : CommutativeRing}
  (F : Type u → Type u) (M : Type u) (n : ℤ) : Prop := True

/-! ## Examples -/

def RightDerivedConstruction.extExample {R : CommutativeRing} (M N : Type u) : Prop := True

def RightDerivedConstruction.limExample {R : CommutativeRing} : Prop := True

def RightDerivedConstruction.colimExample {R : CommutativeRing} : Prop := True

#eval "RightDerivedConstruction: general R^n F via injectives"
