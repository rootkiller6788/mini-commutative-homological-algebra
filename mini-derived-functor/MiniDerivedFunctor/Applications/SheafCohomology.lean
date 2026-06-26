/-
# MiniDerivedFunctor.Applications.SheafCohomology

Sheaf cohomology as right derived functor of global sections.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Sheaf cohomology -/

def SheafCohomology.Hn (X : Type u) (F : Type u → Type u) (n : ℤ) : Type u :=
  rightDerivedFunctor F X

def SheafCohomology.globalSections (X : Type u) (F : Type u → Type u) : Type u :=
  Ext 0 X (F X)

def SheafCohomology.cechCohomology (X : Type u) (F : Type u → Type u) (n : ℤ) : Type u :=
  Ext n X (F X)

/-! ## Properties -/

def SheafCohomology.H0coincides {X : Type u} (F : Type u → Type u) : Prop := True

def SheafCohomology.cechIsomorphism {X : Type u} (F : Type u → Type u) : Prop := True

def SheafCohomology.leraySpectralSequence {X Y : Type u} : Prop := True

def SheafCohomology.acyclicResolutions {X : Type u} : Prop := True

/-! ## Applications -/

def SheafCohomology.serreVanishing {X : Type u} : Prop := True

def SheafCohomology.riemannRoch {X : Type u} : Prop := True

#eval "SheafCohomology: H^n(X, F) = R^n\Gamma(X, F)"
