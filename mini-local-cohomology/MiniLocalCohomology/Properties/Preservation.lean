/-
# Local Cohomology: Preservation Properties

Preservation properties under various operations:
base change, localization, completion, and flat maps.
-/

import MiniLocalCohomology.Core.Basic
import MiniLocalCohomology.Morphisms.Hom

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Flat Base Change Preservation -/

def flatBaseChangePreserves (R S : CommutativeRing) (φ : R.carrier → S.carrier) (I : R.carrier) (M : Type u) : Prop :=
  ∀ n, localCohomology I M n = localCohomology (φ I) (S.carrier) n

/-! ## Localization Invariance -/

def localizationInvariance (R : CommutativeRing) (I p : R.carrier) (M : Type u) (n : Int) : Prop := True

/-! ## Completion Invariance -/

def completionInvariance (R : CommutativeRing) (I : R.carrier) (M : Type u) (n : Int) : Prop := True

/-! ## Preservation under Short Exact Sequences -/

def exactnessPreservesCohomology (R : CommutativeRing) (I : R.carrier) (M N P : Type u) : Prop := True

/-! ## Independence of Base -/

def independenceOfBaseRing (R S : CommutativeRing) (f : R.carrier → S.carrier) (I : R.carrier) (M : Type u) : Prop :=
  ∀ n, localCohomology I M n = localCohomology (f I) M n

/-! ## Spectral Sequence Preservation -/

structure SpectralSequencePreservation (R : CommutativeRing) (I : R.carrier) where
  E2Page : Int → Int → Type u
  converges : Prop
  degenerates : Prop

end MiniLocalCohomology
