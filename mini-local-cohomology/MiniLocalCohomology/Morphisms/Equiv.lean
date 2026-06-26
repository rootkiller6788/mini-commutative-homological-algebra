/-
# Local Cohomology: Equivalences

Equivalences of local cohomology theories and derived equivalences.
-/

import MiniLocalCohomology.Core.Basic
import MiniLocalCohomology.Morphisms.Hom

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Cohomology Equivalence -/

structure CohomologyEquiv (R S : CommutativeRing) where
  ringMap : R.carrier → S.carrier
  inverseMap : S.carrier → R.carrier
  leftInv : ∀ r, inverseMap (ringMap r) = r
  rightInv : ∀ s, ringMap (inverseMap s) = s
  cohomologyPreserving : ∀ (I : R.carrier) (M : Type u) (n : Int),
    localCohomology I M n → localCohomology (ringMap I) M n

/-! ## Derived Equivalence -/

structure DerivedEquivalence (R S : CommutativeRing) where
  functor : Type u → Type u
  inverse : Type u → Type u
  isDerivedEquivalence : Prop

/-! ## Grade Equivalence -/

def gradedEquivalence (R : CommutativeRing) (I : R.carrier) (M N : Type u) : Prop :=
  ∀ n, localCohomology I M n = localCohomology I N n

/-! ## Matlis Duality -/

structure MatlisDuality (R : CommutativeRing) where
  injectiveHull : Type u → Type u
  duality : ∀ M, Prop
  isDualizing : Prop

def matlisDual (R : CommutativeRing) (M : Type u) : Type u := M

/-! ## Local Duality Equivalence -/

structure LocalDualityEquiv (R : CommutativeRing) (I : R.carrier) where
  omega : Type u
  canonicalModule : Type u
  dualityIso : ∀ (M : Type u) (n : Int), Prop

end MiniLocalCohomology
