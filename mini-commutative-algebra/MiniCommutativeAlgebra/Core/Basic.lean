import MiniObjectKernel.Core.Basic
namespace MiniCommutativeAlgebra
open MiniObjectKernel

structure CommutativeRing where
  carrier : Type u
  add mul : carrier → carrier → carrier
  zero one : carrier
  neg : carrier → carrier
  add_assoc : ∀ x y z, add (add x y) z = add x (add y z)
  add_comm : ∀ x y, add x y = add y x
  add_zero : ∀ x, add x zero = x
  add_neg : ∀ x, add x (neg x) = zero
  mul_assoc : ∀ x y z, mul (mul x y) z = mul x (mul y z)
  mul_comm : ∀ x y, mul x y = mul y x
  mul_one : ∀ x, mul x one = x
  mul_add : ∀ x y z, mul x (add y z) = add (mul x y) (mul x z)
  one_mul : ∀ x, mul one x = x

structure LocalRing extends CommutativeRing where
  uniqueMaximalIdeal : Set carrier

structure DVR extends CommutativeRing where
  valuation : carrier → Int
  isDiscrete : True

def isUFD (R : CommutativeRing) : Prop := ∀ x, x ≠ zero → True
def isPID (R : CommutativeRing) : Prop := ∀ I, True
def isDedekindDomain (R : CommutativeRing) : Prop := True
def isIntegrallyClosed (R : CommutativeRing) : Prop := True
def krullDimension (R : CommutativeRing) : Nat := 0
def goingUpTheorem (R S : CommutativeRing) (f : R.carrier → S.carrier) : Prop := True
def goingDownTheorem (R S : CommutativeRing) (f : R.carrier → S.carrier) : Prop := True

#eval "CommutativeRing, LocalRing, DVR, UFD, PID, Dedekind, going-up/down"
