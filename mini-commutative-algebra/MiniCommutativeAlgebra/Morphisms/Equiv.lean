import MiniCommutativeAlgebra.Morphisms.Iso
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

def RingEquiv (R S : CommutativeRing) : Type := RingIso R S

def ringsIsomorphic (R S : CommutativeRing) : Prop :=
  Nonempty (RingIso R S)

def isomorphicIsEquivalence : Equivalence ringsIsomorphic := by
  refine {
    refl := λ R => ⟨RingIso.id R⟩
    symm := ?_
    trans := ?_
  }
  · intro R S h
    rcases h with ⟨i⟩
    exact ⟨RingIso.symm i⟩
  · intro R S T h1 h2
    rcases h1 with ⟨i⟩
    rcases h2 with ⟨j⟩
    exact ⟨RingIso.trans i j⟩

structure NaturalIsomorphism {R S : CommutativeRing} (F G : RingHom R S) where
  component : ∀ x : R.carrier, F.map x = G.map x

def areNaturallyIsomorphic {R S : CommutativeRing} (F G : RingHom R S) : Prop :=
  Nonempty (NaturalIsomorphism F G)

structure AdjointPair {R S : CommutativeRing} (F : RingHom R S) (G : RingHom S R) where
  unit : RingHom R R
  counit : RingHom S S
  triangle_id₁ : ∀ x : R.carrier, counit.map (F.map x) = x
  triangle_id₂ : ∀ y : S.carrier, F.map (counit.map y) = y

def adjointEquivalence {R S : CommutativeRing} (F : RingHom R S) (G : RingHom S R) : Prop :=
  Nonempty (AdjointPair F G)

structure MoritaEquivalence (R S : CommutativeRing) where
  proj : Module R
  inj : Module S
  equivalence : Unit
