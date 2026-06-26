import MiniCommutativeAlgebra.Core.Objects
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

structure Subring (R : CommutativeRing) where
  carrier : Set R.carrier
  zero_mem : R.zero ∈ carrier
  one_mem : R.one ∈ carrier
  add_closed : ∀ a b, a ∈ carrier → b ∈ carrier → R.add a b ∈ carrier
  mul_closed : ∀ a b, a ∈ carrier → b ∈ carrier → R.mul a b ∈ carrier
  neg_closed : ∀ a, a ∈ carrier → R.neg a ∈ carrier

structure Submodule (R : CommutativeRing) (M : Module R) where
  carrier : Set M.carrier
  zero_mem : M.zero ∈ carrier
  add_closed : ∀ a b, a ∈ carrier → b ∈ carrier → M.add a b ∈ carrier
  smul_closed : ∀ r a, a ∈ carrier → M.smul r a ∈ carrier
  neg_closed : ∀ a, a ∈ carrier → M.neg a ∈ carrier

instance : Coe (Subring R) (Set R.carrier) := ⟨λ S => S.carrier⟩
instance : Coe (Ideal R) (Submodule R (Module.mk ?_)) := sorry

def subringInclusion (R : CommutativeRing) (S : Subring R) : RingHom {!} R := sorry

def idealAsSubmodule (R : CommutativeRing) (I : Ideal R) : Submodule R default := sorry

structure Subvariety where
  ring : CommutativeRing
  equations : Set ring.carrier
  solutions : Set ring.carrier

structure Nilradical (R : CommutativeRing) where
  elements : Set R.carrier
  nilpotent : ∀ x, x ∈ elements → ∃ n : Nat, True
  isIdeal : Ideal R

structure JacobsonRadical (R : CommutativeRing) where
  elements : Set R.carrier
  intersection : Ideal R
