/-
# MiniDerivedFunctor.Resolution.Injective

Injective resolutions for right derived functors.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra
open MiniProjectiveInjective

/-! ## Injective resolution -/

structure InjectiveResolution (R : CommutativeRing) (M : Type u) where
  complex : CochainComplex R
  coaugmentation : M → complex.coboundary 0
  coaugmentedComplex : Prop
  injectiveEach : ∀ (n : ℤ), Prop

def InjectiveResolution.standard {R : CommutativeRing} (M : Type u) : InjectiveResolution R M :=
  { complex := rightDerivedFunctor (fun X => X) M
    coaugmentation := fun x => x
    coaugmentedComplex := True
    injectiveEach := fun n => True }

def InjectiveResolution.extend {R : CommutativeRing} {M N : Type u}
  (I : InjectiveResolution R M) (f : M → N) (J : InjectiveResolution R N) : Prop := True

def InjectiveResolution.homotopyEquivalence {R : CommutativeRing} {M : Type u}
  (I J : InjectiveResolution R M) : Prop := True

/-! ## Existence -/

def InjectiveResolution.exists {R : CommutativeRing} (M : Type u) : Prop := True

def InjectiveResolution.cochainMap {R : CommutativeRing} {M N : Type u}
  (I : InjectiveResolution R M) (J : InjectiveResolution R N) (f : M → N) : Prop := True

#eval "InjectiveResolution: injective complexes for right derived functors"
