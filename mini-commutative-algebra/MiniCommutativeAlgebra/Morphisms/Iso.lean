import MiniCommutativeAlgebra.Morphisms.Hom
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

structure RingIso (R S : CommutativeRing) where
  toRingHom : RingHom R S
  inverse : RingHom S R
  left_inv : ∀ x, inverse.map (toRingHom.map x) = x
  right_inv : ∀ x, toRingHom.map (inverse.map x) = x

def RingIso.id (R : CommutativeRing) : RingIso R R := {
  toRingHom := RingHom.id R
  inverse := RingHom.id R
  left_inv := λ x => rfl
  right_inv := λ x => rfl
}

def RingIso.symm {R S : CommutativeRing} (i : RingIso R S) : RingIso S R := {
  toRingHom := i.inverse
  inverse := i.toRingHom
  left_inv := i.right_inv
  right_inv := i.left_inv
}

def RingIso.trans {R S T : CommutativeRing} (i : RingIso R S) (j : RingIso S T) : RingIso R T := {
  toRingHom := RingHom.comp j.toRingHom i.toRingHom
  inverse := RingHom.comp i.inverse j.inverse
  left_inv := λ x => by
    rw [RingHom.comp]
    simp [i.left_inv, j.left_inv]
  right_inv := λ x => by
    rw [RingHom.comp]
    simp [j.right_inv, i.right_inv]
}

structure ModuleIso (R : CommutativeRing) (M N : Module R) where
  toModuleHom : ModuleHom R M N
  inverse : ModuleHom R N M
  left_inv : ∀ x, inverse.map (toModuleHom.map x) = x
  right_inv : ∀ x, toModuleHom.map (inverse.map x) = x

def isomorphismTheorem1 (R : CommutativeRing) (S : CommutativeRing) (f : RingHom R S) : Prop :=
  True

def isomorphismTheorem2 (R : CommutativeRing) (I J : Ideal R) : Prop :=
  True

def chineseRemainder (R : CommutativeRing) (I J : Ideal R) : Prop :=
  True

structure Localization (R : CommutativeRing) (S : Set R.carrier) where
  frac : R.carrier × S
  equivalence : frac → frac → Prop

def localizationUniversalProperty (R : CommutativeRing) (S : Set R.carrier) : Prop :=
  True
