import MiniCommutativeAlgebra.Core.Objects
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

structure AlgebraOverRing (R : CommutativeRing) where
  ring : CommutativeRing
  structureMap : RingHom R ring

def toAbstractAlgebra (R : CommutativeRing) : AlgebraOverRing R := {
  ring := R
  structureMap := RingHom.id R
}

structure HopfAlgebra (R : CommutativeRing) extends AlgebraOverRing R where
  comultiplication : RingHom ring ring
  counit : RingHom ring R
  antipode : RingHom ring ring

def toGroupRing (R : CommutativeRing) (G : Type) : HopfAlgebra R := {
  ring := R
  structureMap := RingHom.id R
  comultiplication := RingHom.id R
  counit := RingHom.id R
  antipode := RingHom.id R
}

structure LieAlgebra (R : CommutativeRing) where
  carrier : Type u
  bracket : carrier → carrier → carrier
  bilinearity : True
  alternating : True
  jacobiIdentity : True

def toUniversalEnvelopingAlgebra (R : CommutativeRing) (g : LieAlgebra R) : AlgebraOverRing R := {
  ring := R
  structureMap := RingHom.id R
}

structure GradedRing (R : CommutativeRing) where
  grading : Nat → Set R.carrier
  decomposition : True

def toGradedRing (R : CommutativeRing) : GradedRing R := {
  grading := λ _ => Set.univ
  decomposition := trivial
}

structure FilteredRing (R : CommutativeRing) where
  filtration : Nat → Set R.carrier
  increasing : ∀ n m, n ≤ m → filtration n ⊆ filtration m

def toFilteredRing (R : CommutativeRing) : FilteredRing R := {
  filtration := λ _ => Set.univ
  increasing := λ n m h => Set.subset_univ _
}

def associatedGraded (R : CommutativeRing) (F : FilteredRing R) : GradedRing R :=
  toGradedRing R
