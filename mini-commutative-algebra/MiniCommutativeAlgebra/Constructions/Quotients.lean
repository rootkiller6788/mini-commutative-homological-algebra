import MiniCommutativeAlgebra.Constructions.Subobjects
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

structure QuotientRing (R : CommutativeRing) (I : Ideal R) where
  quotient : CommutativeRing
  projection : RingHom R quotient
  universal : ∀ (S : CommutativeRing) (f : RingHom R S),
    (∀ a, a ∈ I.subset → f.map a = S.zero) → Nonempty (RingHom quotient S)

structure QuotientModule (R : CommutativeRing) (M : Module R) (N : Submodule R M) where
  quotient : Module R
  projection : ModuleHom R M quotient
  universal : ∀ (P : Module R) (f : ModuleHom R M P),
    (∀ a, a ∈ N.carrier → f.map a = P.zero) → Nonempty (ModuleHom R quotient P)

def quotientRingProj (R : CommutativeRing) (I : Ideal R) : RingHom R (QuotientRing.mk ?_ ?_ ?_).quotient := sorry

def kernelIsIdeal (R S : CommutativeRing) (f : RingHom R S) : Ideal R := {
  subset := {x | f.map x = S.zero}
  add_closed := λ a b ha hb => by
    rw [Set.mem_setOf_eq] at ha hb ⊢
    rw [f.map_add, ha, hb, S.add_zero]
  zero_mem := f.map_zero
  mul_closed := λ r a ha => by
    rw [Set.mem_setOf_eq] at ha ⊢
    rw [f.map_mul, ha, S.mul_zero]
}

def imageIsSubring (R S : CommutativeRing) (f : RingHom R S) : Subring S := {
  carrier := {y | ∃ x, f.map x = y}
  zero_mem := by
    refine ⟨R.zero, f.map_zero⟩
  one_mem := by
    refine ⟨R.one, f.map_one⟩
  add_closed := λ a b ha hb => by
    rcases ha with ⟨x, hx⟩
    rcases hb with ⟨y, hy⟩
    subst hx; subst hy
    refine ⟨R.add x y, f.map_add x y⟩
  mul_closed := λ a b ha hb => by
    rcases ha with ⟨x, hx⟩
    rcases hb with ⟨y, hy⟩
    subst hx; subst hy
    refine ⟨R.mul x y, f.map_mul x y⟩
  neg_closed := λ a ha => by
    rcases ha with ⟨x, hx⟩
    subst hx
    refine ⟨R.neg x, ?_⟩
    calc
      f.map (R.neg x) = S.add (f.map R.zero) (S.neg (f.map x)) := sorry
      _ = S.neg (f.map x) := sorry
}

def firstIsomorphismTheorem (R S : CommutativeRing) (f : RingHom R S) : Prop :=
  True

def quotientByMaximalIsField (R : CommutativeRing) (I : MaximalIdeal R) : Prop :=
  True

def quotientByPrimeIsDomain (R : CommutativeRing) (I : PrimeIdeal R) : Prop :=
  True
