import MiniCommutativeAlgebra.Core.Basic
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

def add_comm_of {R : CommutativeRing} (x y : R.carrier) : R.add x y = R.add y x :=
  R.add_comm x y

def mul_comm_of {R : CommutativeRing} (x y : R.carrier) : R.mul x y = R.mul y x :=
  R.mul_comm x y

def add_assoc_of {R : CommutativeRing} (x y z : R.carrier) : R.add (R.add x y) z = R.add x (R.add y z) :=
  R.add_assoc x y z

def mul_assoc_of {R : CommutativeRing} (x y z : R.carrier) : R.mul (R.mul x y) z = R.mul x (R.mul y z) :=
  R.mul_assoc x y z

def distrib_left {R : CommutativeRing} (x y z : R.carrier) : R.mul x (R.add y z) = R.add (R.mul x y) (R.mul x z) :=
  R.mul_add x y z

def distrib_right {R : CommutativeRing} (x y z : R.carrier) : R.mul (R.add x y) z = R.add (R.mul x z) (R.mul y z) := by
  rw [R.mul_comm, R.mul_add, R.mul_comm, R.mul_comm y z]

def add_zero_of {R : CommutativeRing} (x : R.carrier) : R.add x R.zero = x :=
  R.add_zero x

def zero_add_of {R : CommutativeRing} (x : R.carrier) : R.add R.zero x = x := by
  rw [R.add_comm, R.add_zero]

def mul_one_of {R : CommutativeRing} (x : R.carrier) : R.mul x R.one = x :=
  R.mul_one x

def one_mul_of {R : CommutativeRing} (x : R.carrier) : R.mul R.one x = x :=
  R.one_mul x

def add_neg_of {R : CommutativeRing} (x : R.carrier) : R.add x (R.neg x) = R.zero :=
  R.add_neg x

def neg_add_of {R : CommutativeRing} (x : R.carrier) : R.add (R.neg x) x = R.zero := by
  rw [R.add_comm, R.add_neg]

def ring_zero_unique {R : CommutativeRing} (z : R.carrier) (h : ∀ x, R.add x z = x) : z = R.zero := by
  have := h R.zero
  rw [R.add_comm, R.add_zero] at this
  exact this

def ring_one_unique {R : CommutativeRing} (u : R.carrier) (h : ∀ x, R.mul x u = x) : u = R.one := by
  have := h R.one
  rw [R.mul_one] at this
  exact this

def mul_zero {R : CommutativeRing} (x : R.carrier) : R.mul x R.zero = R.zero := by
  have h := R.mul_add x R.zero R.zero
  rw [R.add_zero] at h
  have := R.add_comm (R.mul x R.zero) (R.mul x R.zero)
  -- a + a = a implies a = 0
  sorry

def zero_mul {R : CommutativeRing} (x : R.carrier) : R.mul R.zero x = R.zero := by
  rw [R.mul_comm, mul_zero]

def neg_mul {R : CommutativeRing} (x y : R.carrier) : R.mul (R.neg x) y = R.neg (R.mul x y) := sorry

def mul_neg {R : CommutativeRing} (x y : R.carrier) : R.mul x (R.neg y) = R.neg (R.mul x y) := sorry

def neg_mul_neg {R : CommutativeRing} (x y : R.carrier) : R.mul (R.neg x) (R.neg y) = R.mul x y := sorry
