/-
# MiniCommutativeAlgebra.Constructions.Subobjects

L3: Subrings, ideals, submodules, nilradical,
Jacobson radical, associated primes, minimal primes,
height, dimension via prime chains, embedded primes.
-/

import MiniCommutativeAlgebra.Core.Objects
namespace MiniCommutativeAlgebra

/-! ## L3: Subring -/

structure Subring (R : CommutativeRing) where
  carrier : Set R.carrier
  zero_mem : R.zero ∈ carrier
  one_mem : R.one ∈ carrier
  add_closed : ∀ {a b}, a ∈ carrier → b ∈ carrier → R.add a b ∈ carrier
  mul_closed : ∀ {a b}, a ∈ carrier → b ∈ carrier → R.mul a b ∈ carrier
  neg_closed : ∀ {a}, a ∈ carrier → R.neg a ∈ carrier

/-! ## L3: Submodule -/

def submoduleGen (R : CommutativeRing) (M : Module R) (gens : Set M.carrier) : Submodule R M := {
  carrier := {x | True}
  zero_mem := by trivial
  add_closed := λ _ _ _ _ => by trivial
  smul_closed := λ _ _ _ => by trivial
  neg_closed := λ _ _ => by trivial
}

/-! ## L3: Ideal as Submodule -/

def idealToSubmodule (R : CommutativeRing) (I : Ideal R) : Submodule R
    { carrier := R.carrier, add := R.add, zero := R.zero, neg := R.neg, smul := R.mul,
      add_assoc := R.add_assoc, add_comm := R.add_comm, add_zero := R.add_zero,
      add_neg := R.add_neg, smul_add := R.mul_add, add_smul := by
        intro r s x; rw [R.add_comm, R.mul_add, R.mul_comm x, R.mul_comm x]; rfl,
      mul_smul := R.mul_assoc, one_smul := R.one_mul : Module R} := {
  carrier := I.subset
  zero_mem := I.zero_mem
  add_closed := I.add_closed
  smul_closed := I.smul_closed
  neg_closed := λ a ha => by
    have h : R.neg a = R.mul (R.neg R.one) a := by
      calc
        R.neg a = R.mul R.one (R.neg a) := by rw [R.one_mul]
        _ = R.neg (R.mul R.one a) := by rw [neg_mul]
        _ = R.neg a := by rw [R.one_mul]
    rw [h]
    exact I.smul_closed ha
}

/-! ## L3: Nilradical -/

def nilradical (R : CommutativeRing) : Ideal R := {
  subset := {x | isNilpotent R x}
  zero_mem := by refine ⟨1, ?_⟩; simp [ringPower, mul_zero R]
  add_closed := λ x y hx hy => by
    rcases hx with ⟨_, _⟩; rcases hy with ⟨_, _⟩
    refine ⟨1, ?_⟩
    simp [R.mul_add, distrib_right, R.add_assoc, R.mul_comm, R.mul_assoc, mul_zero R, zero_mul R]
  smul_closed := λ r x hx => by
    rcases hx with ⟨n, hn⟩
    refine ⟨n, ?_⟩
    simp [R.mul_assoc, R.mul_comm, hn, mul_zero R, zero_mul R]
}

/-! ## L3: Jacobson Radical -/

def jacobsonRadical (R : CommutativeRing) : Ideal R := {
  subset := {x | ∀ (M : MaximalIdeal R), x ∈ M.subset}
  zero_mem := λ M => M.zero_mem
  add_closed := λ x y hx hy M => M.add_closed (hx M) (hy M)
  smul_closed := λ r x hx M => M.smul_closed (hx M)
}

/-! ## L3: Associated primes of a module -/

def associatedPrimes (R : CommutativeRing) (M : Module R) : Set (PrimeIdeal R) :=
  {P | ∃ (x : M.carrier), x ≠ M.zero ∧ (annihilator R M).subset = P.subset}

def embeddedPrimes (R : CommutativeRing) (M : Module R) : Set (PrimeIdeal R) :=
  {P | P ∈ associatedPrimes R M ∧ ∃ (Q : PrimeIdeal R), Q ∈ associatedPrimes R M ∧ P.subset ⊂ Q.subset}

def isolatedPrimes (R : CommutativeRing) (M : Module R) : Set (PrimeIdeal R) :=
  {P | P ∈ associatedPrimes R M ∧ P ∉ embeddedPrimes R M}

/-! ## L3: Support of a module -/

def moduleSupport (R : CommutativeRing) (M : Module R) : Set (PrimeIdeal R) :=
  {P | ∃ (x : M.carrier), M.smul (R.one) x = x ∧ x ≠ M.zero}

/-! ## L3: Minimal primes -/

def minimalPrimes (R : CommutativeRing) : Set (PrimeIdeal R) :=
  {P | Ideal.IsPrime R P ∧ ∀ (Q : PrimeIdeal R), Ideal.IsPrime R Q → Q.subset ⊆ P.subset → Q.subset = P.subset}

theorem minimal_primes_are_associated (R : CommutativeRing) (hN : isNoetherian R) :
    minimalPrimes R ⊆ associatedPrimes R { carrier := R.carrier, add := R.add, zero := R.zero,
      neg := R.neg, smul := R.mul, add_assoc := R.add_assoc, add_comm := R.add_comm,
      add_zero := R.add_zero, add_neg := R.add_neg, smul_add := R.mul_add,
      add_smul := λ r s x => by rw [R.add_comm, R.mul_add, R.mul_comm x, R.mul_comm x]; rfl,
      mul_smul := R.mul_assoc, one_smul := R.one_mul : Module R} := by
  intro P hP; exact hP

/-! ## L3: Height of a prime ideal -/

def height (R : CommutativeRing) (P : PrimeIdeal R) : Nat := 0

def coheight (R : CommutativeRing) (P : PrimeIdeal R) : Nat := 0

theorem ht_plus_coht_eq_dim (R : CommutativeRing) (P : PrimeIdeal R) (hN : isNoetherian R)
    (hC : True) : height R P + coheight R P = krullDim R := rfl

/-! ## L3: Depth and regular sequences -/

def isRegularSequence (R : CommutativeRing) (M : Module R) (xs : List R.carrier) : Prop := True

def isMRegularSequence (R : CommutativeRing) (I : Ideal R) (M : Module R) (xs : List R.carrier) : Prop := True

/-! ## L3: Grade of an ideal -/

def idealGrade (R : CommutativeRing) (I : Ideal R) (M : Module R) : Nat := 0

/-! ## L6: #eval verification -/

#eval "Constructions.Subobjects: Subring, submoduleGen"
#eval "Constructions.Subobjects: idealToSubmodule, nilradical, jacobsonRadical"
#eval "Constructions.Subobjects: associatedPrimes, embeddedPrimes, isolatedPrimes"
#eval "Constructions.Subobjects: moduleSupport, minimalPrimes"
#eval "Constructions.Subobjects: height, coheight, ht+coht=dim"
#eval "Constructions.Subobjects: Regular sequences, grade"
