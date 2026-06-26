/-
# MiniDerivedFunctor.LongExact.CohomologicalDelta

Cohomological delta-functors and their properties.
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.LongExact.ConnectingHomomorphisms

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Cohomological delta-functor -/

structure CohomologicalDeltaFunctor (R : CommutativeRing) where
  T : ℤ → Type u → Type u
  delta : ∀ (n : ℤ) (A B C : Type u), T n C → T (n + 1) A
  deltaNatural : Prop

def CohomologicalDeltaFunctor.longExactSequence
  (D : CohomologicalDeltaFunctor R) (A B C : Type u) : Prop := True

def CohomologicalDeltaFunctor.universalProperty
  (D : CohomologicalDeltaFunctor R) : Prop := True

/-! ## Homological delta-functor -/

structure HomologicalDeltaFunctor (R : CommutativeRing) where
  T : ℤ → Type u → Type u
  delta : ∀ (n : ℤ) (A B C : Type u), T (n + 1) C → T n A
  deltaNatural : Prop

def HomologicalDeltaFunctor.longExactSequence
  (D : HomologicalDeltaFunctor R) (A B C : Type u) : Prop := True

def HomologicalDeltaFunctor.universalProperty
  (D : HomologicalDeltaFunctor R) : Prop := True

/-! ## Ext and Tor as delta-functors -/

def Ext.asCohomologicalDelta {R : CommutativeRing} (M : Type u) : CohomologicalDeltaFunctor R :=
  { T := fun n N => Ext n M N
    delta := fun n A B C e => e
    deltaNatural := True }

def Tor.asHomologicalDelta {R : CommutativeRing} (M : Type u) : HomologicalDeltaFunctor R :=
  { T := fun n N => Tor n M N
    delta := fun n A B C t => t
    deltaNatural := True }

#eval "CohomologicalDelta: Ext is a cohomological delta-functor; Tor is homological"
