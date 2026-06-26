/-
# MiniDerivedFunctor.Resolution.Projective

Projective resolutions for left derived functors.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra
open MiniProjectiveInjective

/-! ## Projective resolution -/

structure ProjectiveResolution (R : CommutativeRing) (M : Type u) where
  complex : ChainComplex R
  augmentation : complex.modules 0 → M
  augmentedComplex : Prop
  projectiveEach : ∀ (n : ℤ), Prop

def ProjectiveResolution.standard {R : CommutativeRing} (M : Type u) : ProjectiveResolution R M :=
  { complex := leftDerivedFunctor (fun X => X) M
    augmentation := fun x => x
    augmentedComplex := True
    projectiveEach := fun n => True }

def ProjectiveResolution.lift {R : CommutativeRing} {M N : Type u}
  (P : ProjectiveResolution R M) (f : M → N) (Q : ProjectiveResolution R N) : Prop := True

def ProjectiveResolution.homotopyEquivalence {R : CommutativeRing} {M : Type u}
  (P Q : ProjectiveResolution R M) : Prop := True

/-! ## Existence -/

def ProjectiveResolution.exists {R : CommutativeRing} (M : Type u) : Prop := True

def ProjectiveResolution.chainMap {R : CommutativeRing} {M N : Type u}
  (P : ProjectiveResolution R M) (Q : ProjectiveResolution R N) (f : M → N) : Prop := True

#eval "ProjectiveResolution: projective complexes for left derived functors"
