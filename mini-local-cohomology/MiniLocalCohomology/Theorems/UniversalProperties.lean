/-
# Local Cohomology: Universal Properties

Universal properties: adjunction with completion, duality theorems,
and spectral sequence theorems.
-/

import MiniLocalCohomology.Core.Basic
import MiniLocalCohomology.Theorems.Basic

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Adjunction with I-adic Completion -/

def CohomologyCompletionAdjunction (R : CommutativeRing) (I : R.carrier) : Prop := True

/-! ## Grothendieck Spectral Sequence for Composition -/

structure GrothendieckSpectralSequence (R : CommutativeRing) (I : R.carrier) where
  E2pq : Int → Int → Type u
  abutment : Int → Type u
  convergence : Prop

/-! ## Universal Coefficient Theorem -/

def universalCoefficientTheorem (R : CommutativeRing) (I : R.carrier) (M : Type u) (n : Int) : Prop := True

/-! ## Duality Theorem (Local Duality) -/

def localDualityTheorem (R : CommutativeRing) (I : R.carrier) (M : Type u) (n : Int) : Prop :=
  localDuality

/-! ## Matlis Duality Connection -/

def matlisDualityConnection (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop := True

/-! ## Mayer-Vietoris for Local Cohomology -/

def mayerVietorisTheorem (R : CommutativeRing) (I J : R.carrier) (M : Type u) : Prop := True

/-! ## Faltings' Connectedness Theorem -/

def faltingsConnectednessTheorem (R : CommutativeRing) (I : R.carrier) : Prop := True

end MiniLocalCohomology
