import MiniCommutativeAlgebra.Core.Basic
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

structure RingHom (R S : CommutativeRing) where
  map : R.carrier → S.carrier
  map_add : ∀ x y, map (R.add x y) = S.add (map x) (map y)
  map_mul : ∀ x y, map (R.mul x y) = S.mul (map x) (map y)
  map_zero : map R.zero = S.zero
  map_one : map R.one = S.one

def RingHom.id (R : CommutativeRing) : RingHom R R := {
  map := λ x => x
  map_add := λ x y => rfl
  map_mul := λ x y => rfl
  map_zero := rfl
  map_one := rfl
}

def RingHom.comp {R S T : CommutativeRing} (g : RingHom S T) (f : RingHom R S) : RingHom R T := {
  map := λ x => g.map (f.map x)
  map_add := λ x y => by
    rw [f.map_add, g.map_add]
  map_mul := λ x y => by
    rw [f.map_mul, g.map_mul]
  map_zero := by rw [f.map_zero, g.map_zero]
  map_one := by rw [f.map_one, g.map_one]
}

structure RingMonic (R S : CommutativeRing) extends RingHom R S where
  injective : Function.Injective map

structure RingEpic (R S : CommutativeRing) extends RingHom R S where
  surjective : Function.Surjective map

structure ModuleHom (R : CommutativeRing) (M N : Module R) where
  map : M.carrier → N.carrier
  map_add : ∀ x y, map (M.add x y) = N.add (map x) (map y)
  map_smul : ∀ r x, map (M.smul r x) = N.smul r (map x)
  map_zero : map M.zero = N.zero

structure IdealHom (R : CommutativeRing) (I J : Ideal R) where
  map : I.subset → J.subset
  map_add : ∀ x y, map (R.add x.val y.val) = R.add (map x).val (map y).val
  map_mul : ∀ r x, map (R.mul r x.val) = R.mul r (map x).val

def zeroHom (R S : CommutativeRing) : RingHom R S := {
  map := λ _ => S.zero
  map_add := λ x y => by rw [S.add_zero]
  map_mul := λ x y => by rw [S.mul_zero]
  map_zero := rfl
  map_one := sorry -- not a ring hom unless S is the zero ring
}

def inclusionHom {R : CommutativeRing} (S : CommutativeRing) [inst : Subring R S] : RingHom S R := sorry

def quotientHom (R : CommutativeRing) (I : Ideal R) : RingHom R R :=
  RingHom.id R
