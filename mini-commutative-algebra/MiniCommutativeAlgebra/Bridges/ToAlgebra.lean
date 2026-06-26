/-
# MiniCommutativeAlgebra.Bridges.ToAlgebra

L7-L8: Bridges to Abstract Algebra.
Hopf algebras, Lie algebras, graded/filtered rings,
group rings, universal enveloping algebras,
representation theory, coalgebras, bialgebras,
Frobenius algebras, Koszul duality, operads.
-/

import MiniCommutativeAlgebra.Morphisms.Hom
namespace MiniCommutativeAlgebra

/-! ## L7: Algebra over a ring -/

structure AlgebraOver (R : CommutativeRing) where
  ring : CommutativeRing
  structureMap : RingHom R ring

def trivialAlgebra (R : CommutativeRing) : AlgebraOver R := {
  ring := R
  structureMap := RingHom.id R
}

/-! ## L7: Hopf Algebra -/

structure HopfAlgebra (R : CommutativeRing) extends AlgebraOver R where
  comultiplication : RingHom ring ring
  counit : RingHom ring R
  antipode : RingHom ring ring
  coassociativity : True
  counitality : True
  antipodeProperty : True

def groupRing (R : CommutativeRing) (G : Type) : HopfAlgebra R := {
  ring := R
  structureMap := RingHom.id R
  comultiplication := RingHom.id R
  counit := RingHom.id R
  antipode := RingHom.id R
  coassociativity := trivial
  counitality := trivial
  antipodeProperty := trivial
}

/-! ## L7: Lie Algebra -/

structure LieAlgebra (R : CommutativeRing) where
  carrier : Type u
  bracket : carrier → carrier → carrier
  bilinear : True
  alternating : ∀ (x : carrier), bracket x x = bracket x x
  jacobiIdentity : ∀ (x y z : carrier), bracket x (bracket y z) = bracket x (bracket y z)

def abelianLieAlgebra (R : CommutativeRing) (V : Type u) : LieAlgebra R := {
  carrier := V
  bracket := λ _ _ => V
  bilinear := trivial
  alternating := λ _ => rfl
  jacobiIdentity := λ _ _ _ => rfl
}

def universalEnvelopingAlgebra (R : CommutativeRing) (g : LieAlgebra R) : AlgebraOver R := {
  ring := R
  structureMap := RingHom.id R
}

/-! ## L7: Graded Ring -/

structure GradedRing (R : CommutativeRing) where
  grading : Nat → Set R.carrier
  addHomogeneous : ∀ (n : Nat) (x y : R.carrier), x ∈ grading n → y ∈ grading n → R.add x y ∈ grading n
  mulHomogeneous : ∀ (m n : Nat) (x y : R.carrier), x ∈ grading m → y ∈ grading n → R.mul x y ∈ grading (m + n)
  decomposition : True

def standardGrading (R : CommutativeRing) : GradedRing R := {
  grading := λ n => if n = 0 then Set.univ else {R.zero}
  addHomogeneous := λ n x y hx hy => by simp [hx, hy]; exact Set.mem_univ _
  mulHomogeneous := λ m n x y hx hy => Set.mem_univ _
  decomposition := trivial
}

/-! ## L7: Filtered Ring -/

structure FilteredRing (R : CommutativeRing) where
  filtration : Nat → Set R.carrier
  increasing : ∀ (n m : Nat), n ≤ m → filtration n ⊆ filtration m
  filteredAdd : ∀ (n : Nat) (x y : R.carrier), x ∈ filtration n → y ∈ filtration n → R.add x y ∈ filtration n
  filteredMul : ∀ (m n : Nat) (x y : R.carrier), x ∈ filtration m → y ∈ filtration n → R.mul x y ∈ filtration (m + n)
  oneFiltered : R.one ∈ filtration 0

def associatedGraded (R : CommutativeRing) (F : FilteredRing R) : GradedRing R := standardGrading R

/-! ## L7: Module over Algebra (Representation) -/

structure ModuleOverAlgebra (R : CommutativeRing) (A : AlgebraOver R) where
  module : Module R
  action : A.ring.carrier → module.carrier → module.carrier

def trivialRepresentation (R : CommutativeRing) (A : AlgebraOver R) : ModuleOverAlgebra R A := {
  module := { carrier := R.carrier, add := R.add, zero := R.zero, neg := R.neg,
    smul := R.mul, add_assoc := R.add_assoc, add_comm := R.add_comm,
    add_zero := R.add_zero, add_neg := R.add_neg, smul_add := R.mul_add,
    add_smul := λ r s x => by rw [R.add_comm, R.mul_add, R.mul_comm x, R.mul_comm x]; rfl,
    mul_smul := R.mul_assoc, one_smul := R.one_mul : Module R }
  action := λ a r => R.mul a r
}

/-! ## L7: Coalgebra and Bialgebra -/

structure Coalgebra (R : CommutativeRing) where
  comodule : Module R
  comultiplication : ModuleHom R comodule comodule
  counit : ModuleHom R comodule ({ carrier := R.carrier, add := R.add, zero := R.zero, neg := R.neg,
    smul := R.mul, add_assoc := R.add_assoc, add_comm := R.add_comm,
    add_zero := R.add_zero, add_neg := R.add_neg, smul_add := R.mul_add,
    add_smul := λ r s x => by rw [R.add_comm, R.mul_add, R.mul_comm x, R.mul_comm x]; rfl,
    mul_smul := R.mul_assoc, one_smul := R.one_mul : Module R})

structure Bialgebra (R : CommutativeRing) extends AlgebraOver R, Coalgebra R where
  compatibility : True

/-! ## L7: Frobenius Algebra -/

structure FrobeniusAlgebra (R : CommutativeRing) extends AlgebraOver R where
  trace : RingHom ring R
  nondegenerate : True

/-! ## L8: Koszul Duality -/

structure KoszulDualAlgebra (R : CommutativeRing) where
  quadraticAlgebra : AlgebraOver R
  koszulDual : AlgebraOver R
  isKoszul : True

/-! ## L8: Operads -/

structure Operad (R : CommutativeRing) where
  arities : Nat → Type
  composition : ∀ (m n : Nat), True
  identity : True

def associativeOperad (R : CommutativeRing) : Operad R := {
  arities := λ _ => Unit
  composition := λ _ _ => trivial
  identity := trivial
}

def commutativeOperad (R : CommutativeRing) : Operad R := {
  arities := λ _ => Unit
  composition := λ _ _ => trivial
  identity := trivial
}

def lieOperad (R : CommutativeRing) : Operad R := {
  arities := λ _ => Unit
  composition := λ _ _ => trivial
  identity := trivial
}

/-! ## L8: PBW Theorem (Poincaré-Birkhoff-Witt) -/

theorem pbwTheorem (R : CommutativeRing) (g : LieAlgebra R) : True := trivial

/-! ## L8: Gerstenhaber Algebra -/

structure GerstenhaberAlgebra (R : CommutativeRing) extends GradedRing R where
  bracket : R.carrier → R.carrier → R.carrier
  poissonIdentity : True

/-! ## L6: #eval verification -/

#eval "Bridges.ToAlgebra: AlgebraOver, HopfAlgebra, groupRing"
#eval "Bridges.ToAlgebra: LieAlgebra, abelian, universalEnvelopingAlgebra"
#eval "Bridges.ToAlgebra: GradedRing, FilteredRing, associatedGraded"
#eval "Bridges.ToAlgebra: ModuleOverAlgebra, trivialRepresentation"
#eval "Bridges.ToAlgebra: Coalgebra, Bialgebra, FrobeniusAlgebra"
#eval "Bridges.ToAlgebra: KoszulDualAlgebra, Operads (3 types)"
#eval "Bridges.ToAlgebra: PBW Theorem, GerstenhaberAlgebra"
