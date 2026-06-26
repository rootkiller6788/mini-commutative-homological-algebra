/-
# MiniDerivedFunctor.Resolution.Flat

Flat resolutions for Tor functors.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Flat resolution -/

structure FlatResolution (R : CommutativeRing) (M : Type u) where
  complex : ChainComplex R
  augmentation : complex.modules 0 → M
  flatEach : ∀ (n : ℤ), Prop

def FlatResolution.standard {R : CommutativeRing} (M : Type u) : FlatResolution R M :=
  { complex := leftDerivedFunctor (fun X => X) M
    augmentation := fun x => x
    flatEach := fun n => True }

def FlatResolution.exists {R : CommutativeRing} (M : Type u) : Prop := True

def FlatResolution.compareToProjective {R : CommutativeRing} (M : Type u) : Prop := True

/-! ## Flat modules -/

def FlatModule (R : CommutativeRing) (M : Type u) : Prop := True

def FlatModule.tensorExact {R : CommutativeRing} (M : Type u) : Prop := True

def FlatModule.preservedByDirectSum {R : CommutativeRing} (M : Type u) : Prop := True

#eval "FlatResolution: flat complexes for Tor functors"
