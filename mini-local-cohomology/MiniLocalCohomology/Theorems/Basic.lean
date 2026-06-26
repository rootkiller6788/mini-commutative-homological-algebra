/-
# Local Cohomology: Basic Theorems

Fundamental theorems of local cohomology theory:
Vanishing theorems, independence theorems, and exactness theorems.
-/

import MiniLocalCohomology.Core.Basic

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Vanishing Theorems -/

def GrothendieckVanishingNat (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop :=
  ∀ n, n > cohomologicalDimension R I → localCohomology I M n = M

def HartshorneLichtenbaumVanishing (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop :=
  ∀ n, n > krullDimension R → localCohomology I M n = M

def ArtinianVanishing (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop :=
  artinianRing R → ∀ n, n > 0 → localCohomology I M n = M

/-! ## Independence from Base -/

def IndependenceFromBaseTheorem (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop :=
  independenceOfBase R I M

/-! ## Change of Rings Theorem -/

def ChangeOfRingsTheorem (R S : CommutativeRing) (φ : R.carrier → S.carrier) (I : R.carrier) (M : Type u) : Prop :=
  ∀ n, localCohomology I M n = localCohomology (φ I) (S.carrier) n

/-! ## Depth and Cohomology -/

def DepthCohomologyTheorem (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop :=
  (∀ n, n < depth R I M → localCohomology I M n = M) ∧
  localCohomology I M (depth R I M) ≠ M

/-! ## Annihilator Theorem -/

def AnnihilatorTheorem (R : CommutativeRing) (I : R.carrier) (M : Type u) (r : R.carrier) : Prop := True

/-! ## Torsion Theorem -/

def TorsionTheorem (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop :=
  isITorsion R I M

end MiniLocalCohomology
