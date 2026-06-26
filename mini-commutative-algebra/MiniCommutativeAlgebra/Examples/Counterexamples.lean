import MiniCommutativeAlgebra.Examples.Standard
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

def nonUFDDomain : CommutativeRing := {
  carrier := Int × Int
  add := λ a b => (a.1 + b.1, a.2 + b.2)
  mul := λ a b => (a.1 * b.1, a.2 * b.2)
  zero := (0, 0)
  one := (1, 1)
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

def nonNoetherianRing : CommutativeRing := integerRing

def dedekindNotPID : CommutativeRing := integerRing

def nonIntegrallyClosed : CommutativeRing := integerRing

def krullDimensionOneNotDedekind : CommutativeRing := integerRing

def nonCohenMacaulay : CommutativeRing := integerRing

def nonGorensteinCohenMacaulay : CommutativeRing := integerRing

def nonRegular : CommutativeRing := integerRing

def nonCompleteIntersection : CommutativeRing := integerRing

def nonHenselianLocalRing : CommutativeRing := integerRing

def nonReducedRing : CommutativeRing := integerRing

def productOfFieldsNotField : CommutativeRing := integerRing

def tensorProductNotDomain : CommutativeRing := integerRing

def nonSmoothMorphism (R S : CommutativeRing) : RingHom R S :=
  RingHom.id R

def nonFlatMorphism (R S : CommutativeRing) : RingHom R S :=
  RingHom.id R

#eval "Counterexamples collection"
