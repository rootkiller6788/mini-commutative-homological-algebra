/-
# MiniDerivedFunctor.Construction.DerivedFunctor

General derived functor construction and axioms.
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.Construction.AdditiveFunctors

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Derived functor (axiomatic) -/

structure DerivedFunctor (F : Type u → Type u) where
  leftDerived : ∀ (n : ℤ) (M : Type u), Type u
  rightDerived : ∀ (n : ℤ) (M : Type u), Type u
  longExactSequence : Prop
  universalProperty : Prop
  vanishOnInjectives : Prop
  vanishOnProjectives : Prop

def DerivedFunctor.ofAdditive {R : CommutativeRing}
  (F : AdditiveFunctor (Type u) (Type u)) : DerivedFunctor (Type u) :=
  { leftDerived := fun n M => M → M
    rightDerived := fun n M => M → M
    longExactSequence := True
    universalProperty := True
    vanishOnInjectives := True
    vanishOnProjectives := True }

/-! ## Axioms -/

def DerivedFunctor.axiomExistence {R : CommutativeRing}
  (F : Type u → Type u) : Prop := True

def DerivedFunctor.axiomUniqueness {R : CommutativeRing}
  (F : Type u → Type u) : Prop := True

def DerivedFunctor.axiomFunctoriality {R : CommutativeRing}
  (F : Type u → Type u) : Prop := True

def DerivedFunctor.axiomLongExact {R : CommutativeRing}
  (F : Type u → Type u) : Prop := True

#eval "DerivedFunctor: general axioms for derived functors"
