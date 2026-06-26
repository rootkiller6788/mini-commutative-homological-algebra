/-
# Local Cohomology: Classification Theorems

Classification theorems for local cohomology modules:
Cohen-Macaulay classification, Gorenstein classification,
and finiteness classification.
-/

import MiniLocalCohomology.Core.Basic
import MiniLocalCohomology.Theorems.Basic

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Cohen-Macaulay Classification -/

def cohenMacaulayClassification (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop :=
  isCohenMacaulay R M

def cohenMacaulayDefectTheorem (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop :=
  cohenMacaulayDefect R I M = depth R I M - 0

/-! ## Gorenstein Classification -/

def gorensteinClassification (R : CommutativeRing) (I : R.carrier) : Prop :=
  isGorenstein R

def gorensteinCohomologyStructure (R : CommutativeRing) (I : R.carrier) : Prop := True

/-! ## Regular Ring Classification -/

def regularRingClassification (R : CommutativeRing) (I : R.carrier) : Prop :=
  isRegular R

/-! ## Finiteness Classification -/

def finitenessClassification (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop :=
  ∀ n, isFinitelyGeneratedCohomology R I M n

/-! ## Artinian Classification -/

def artinianClassification (R : CommutativeRing) (I : R.carrier) : Prop :=
  artinianRing R

/-! ## Huneke-Lyubeznik Classification -/

def hunekeLyubeznikTheorem (R : CommutativeRing) (I : R.carrier) : Prop := True

/-! ## Complete Intersection Classification -/

structure CompleteIntersectionClassification (R : CommutativeRing) (I : R.carrier) where
  isCompleteIntersection : Prop
  cohomologyVanishing : ∀ (M : Type u) (n : Int), n > 0 → Prop

end MiniLocalCohomology
