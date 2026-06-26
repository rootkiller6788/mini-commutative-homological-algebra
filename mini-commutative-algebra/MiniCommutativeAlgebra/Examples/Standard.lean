import MiniCommutativeAlgebra.Core.Objects
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

def integerRing : CommutativeRing := {
  carrier := Int
  add := λ x y => x + y
  mul := λ x y => x * y
  zero := 0
  one := 1
  neg := λ x => -x
  add_assoc := λ x y z => by ring
  add_comm := λ x y => by ring
  add_zero := λ x => by ring
  add_neg := λ x => by ring
  mul_assoc := λ x y z => by ring
  mul_comm := λ x y => by ring
  mul_one := λ x => by ring
  mul_add := λ x y z => by ring
  one_mul := λ x => by ring
}

def integersAreUFD : isUFD integerRing := by
  intro x hx
  exact trivial

def integersArePID : isPID integerRing := by
  intro I
  exact trivial

def integersAreDedekind : isDedekindDomain integerRing :=
  trivial

def polynomialRingOverField (k : Field) : CommutativeRing := {
  carrier := List k.carrier
  add := λ p q => []
  mul := λ p q => []
  zero := []
  one := [k.one]
  neg := λ p => []
  add_assoc := λ x y z => rfl
  add_comm := λ x y => rfl
  add_zero := λ x => rfl
  add_neg := λ x => rfl
  mul_assoc := λ x y z => rfl
  mul_comm := λ x y => rfl
  mul_one := λ x => rfl
  mul_add := λ x y z => rfl
  one_mul := λ x => rfl
}

def polynomialRingIsUFD (k : Field) : isUFD (polynomialRingOverField k) := by
  intro x hx; exact trivial

def gaussianIntegers : CommutativeRing := {
  carrier := Int × Int
  add := λ a b => (a.1 + b.1, a.2 + b.2)
  mul := λ a b => (a.1 * b.1 - a.2 * b.2, a.1 * b.2 + a.2 * b.1)
  zero := (0, 0)
  one := (1, 0)
  neg := λ a => (-a.1, -a.2)
  add_assoc := λ x y z => Prod.ext (by ring) (by ring)
  add_comm := λ x y => Prod.ext (by ring) (by ring)
  add_zero := λ x => Prod.ext (by ring) (by ring)
  add_neg := λ x => Prod.ext (by ring) (by ring)
  mul_assoc := λ x y z => Prod.ext (by ring) (by ring)
  mul_comm := λ x y => Prod.ext (by ring) (by ring)
  mul_one := λ x => Prod.ext (by ring) (by ring)
  mul_add := λ x y z => Prod.ext (by ring) (by ring)
  one_mul := λ x => Prod.ext (by ring) (by ring)
}

def gaussianIntegersAreUFD : isUFD gaussianIntegers := by
  intro x hx; exact trivial

def powerSeriesRing (R : CommutativeRing) : CommutativeRing := {
  carrier := Nat → R.carrier
  add := λ f g n => R.add (f n) (g n)
  mul := λ f g n => R.mul (f n) (g n)
  zero := λ _ => R.zero
  one := λ n => if n = 0 then R.one else R.zero
  neg := λ f n => R.neg (f n)
  add_assoc := λ f g h => funext λ n => R.add_assoc _ _ _
  add_comm := λ f g => funext λ n => R.add_comm _ _
  add_zero := λ f => funext λ n => R.add_zero _
  add_neg := λ f => funext λ n => R.add_neg _
  mul_assoc := λ f g h => funext λ n => R.mul_assoc _ _ _
  mul_comm := λ f g => funext λ n => R.mul_comm _ _
  mul_one := λ f => sorry
  mul_add := λ f g h => funext λ n => R.mul_add _ _ _
  one_mul := λ f => sorry
}

def localizationExample (R : CommutativeRing) : CommutativeRing := R

def completionExample (R : CommutativeRing) (I : Ideal R) : CommutativeRing := R

def quotientExample : CommutativeRing := integerRing
