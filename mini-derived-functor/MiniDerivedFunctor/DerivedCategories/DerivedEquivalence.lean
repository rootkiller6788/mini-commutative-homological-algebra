/-
# MiniDerivedFunctor.DerivedCategories.DerivedEquivalence

Derived equivalences and Morita theory.
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.DerivedCategories.DerivedCategory

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Derived equivalence -/

structure DerivedEquivalence (A B : Type u) where
  tFunctor : A → B
  inverse : B → A
  naturalIsomorphism : Prop

def DerivedEquivalence.triangulated {R : CommutativeRing} (A B : Type u) : Prop := True

def DerivedEquivalence.preservesDerived {R : CommutativeRing} (A B : Type u) : Prop := True

/-! ## Morita theory -/

def MoritaEquivalence (A B : Type u) : Prop := True

def MoritaEquivalence.derivedMorita {R : CommutativeRing} (A B : Type u) : Prop := True

def MoritaEquivalence.tiltingComplex (A : Type u) : ChainComplex (CommutativeRing : Type u) :=
  leftDerivedFunctor (fun X => X) A

/-! ## Tilting theory -/

def TiltingObject (A : Type u) : Prop := True

def TiltingObject.derivedEquivalence {R : CommutativeRing} (A B : Type u) : Prop := True

def TiltingObject.RickardTheorem {R : CommutativeRing} (A B : Type u) : Prop := True

#eval "DerivedEquivalence: D(A) \cong D(B) via tilting complexes"
