/-
# Local Cohomology: Isomorphisms

Isomorphism structures for local cohomology modules.
-/

import MiniLocalCohomology.Core.Basic
import MiniLocalCohomology.Morphisms.Hom

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Cohomology Isomorphism -/

structure CohomologyIso (R : CommutativeRing) (I : R.carrier) (M N : Type u) where
  toHom : CohomologyHom R I M N
  invHom : CohomologyHom R I N M
  leftInv : ∀ n x, CohomologyHom.maps invHom n (CohomologyHom.maps toHom n x) = x
  rightInv : ∀ n y, CohomologyHom.maps toHom n (CohomologyHom.maps invHom n y) = y

/-! ## Identity and Symmetry -/

def CohomologyIso.id (R : CommutativeRing) (I : R.carrier) (M : Type u) : CohomologyIso R I M M where
  toHom := CohomologyHom.id R I M
  invHom := CohomologyHom.id R I M
  leftInv n x := rfl
  rightInv n y := rfl

def CohomologyIso.symm (R : CommutativeRing) (I : R.carrier) (M N : Type u)
    (iso : CohomologyIso R I M N) : CohomologyIso R I N M where
  toHom := iso.invHom
  invHom := iso.toHom
  leftInv := iso.rightInv
  rightInv := iso.leftInv

/-! ## Transitivity -/

def CohomologyIso.trans (R : CommutativeRing) (I : R.carrier) (M N P : Type u)
    (iso1 : CohomologyIso R I M N) (iso2 : CohomologyIso R I N P) : CohomologyIso R I M P where
  toHom := CohomologyHom.comp R I M N P iso2.toHom iso1.toHom
  invHom := CohomologyHom.comp R I P N M iso1.invHom iso2.invHom
  leftInv n x := by
    simp [CohomologyHom.comp, iso2.leftInv, iso1.leftInv]
  rightInv n y := by
    simp [CohomologyHom.comp, iso1.rightInv, iso2.rightInv]

/-! ## Independence of the Defining Ideal -/

structure IdealIndependence (R : CommutativeRing) (I J : R.carrier) where
  sameRadical : Prop
  cohomologyIso : ∀ (M : Type u), CohomologyIso R I M M → CohomologyIso R J M M

/-! ## Mayer-Vietoris for Two Ideals -/

structure MayerVietorisIso (R : CommutativeRing) (I J : R.carrier) (M : Type u) (n : Int) where
  isomorphism : Type u
  longExact : Prop

end MiniLocalCohomology
