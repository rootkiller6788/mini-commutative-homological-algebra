import MiniCommutativeAlgebra.Core.Basic
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

structure Module (R : CommutativeRing) where
  carrier : Type u
  add : carrier → carrier → carrier
  zero : carrier
  neg : carrier → carrier
  smul : R.carrier → carrier → carrier
  add_assoc : ∀ x y z, add (add x y) z = add x (add y z)
  add_comm : ∀ x y, add x y = add y x
  add_zero : ∀ x, add x zero = x
  add_neg : ∀ x, add x (neg x) = zero
  smul_add : ∀ r x y, smul r (add x y) = add (smul r x) (smul r y)
  add_smul : ∀ r s x, smul (R.add r s) x = add (smul r x) (smul s x)
  mul_smul : ∀ r s x, smul (R.mul r s) x = smul r (smul s x)
  one_smul : ∀ x, smul R.one x = x

structure Ideal (R : CommutativeRing) where
  subset : Set R.carrier
  add_closed : ∀ a b, a ∈ subset → b ∈ subset → R.add a b ∈ subset
  zero_mem : R.zero ∈ subset
  mul_closed : ∀ r a, a ∈ subset → R.mul r a ∈ subset

structure PrimeIdeal (R : CommutativeRing) extends Ideal R where
  isPrime : ∀ a b, R.mul a b ∈ subset → a ∈ subset ∨ b ∈ subset

structure MaximalIdeal (R : CommutativeRing) extends Ideal R where
  isMaximal : subset ≠ Set.univ ∧ ∀ J : Ideal R, subset ⊆ J.subset → J.subset = subset ∨ J.subset = Set.univ

structure Field extends CommutativeRing where
  mul_inv : carrier → carrier
  mul_inv_cancel : ∀ x, x ≠ zero → mul x (mul_inv x) = one

structure PolynomialRing (R : CommutativeRing) where
  coeff : Nat → R.carrier
  support : Set Nat

structure PowerSeriesRing (R : CommutativeRing) where
  coeff : Nat → R.carrier

structure FractionField (R : CommutativeRing) where
  num den : R.carrier
  den_nonzero : den ≠ R.zero

def zeroIdeal (R : CommutativeRing) : Ideal R := {
  subset := {R.zero}
  add_closed := λ a b ha hb => by
    simp [Set.mem_setOf_eq] at ha hb
    subst ha; subst hb
    exact R.add_zero R.zero
  zero_mem := rfl
  mul_closed := λ r a ha => by
    simp [Set.mem_setOf_eq] at ha
    subst ha
    have := R.mul_add r R.zero R.zero
    -- mul x 0 = 0
    exact calc
      R.mul r R.zero = R.mul r (R.add R.zero R.zero) := by rw [R.add_zero]
      _ = R.add (R.mul r R.zero) (R.mul r R.zero) := by rw [R.mul_add]
      -- then deduce it's zero
    sorry
}

def unitIdeal (R : CommutativeRing) : Ideal R := {
  subset := Set.univ
  add_closed := λ a b ha hb => Set.mem_univ _
  zero_mem := Set.mem_univ _
  mul_closed := λ r a ha => Set.mem_univ _
}
