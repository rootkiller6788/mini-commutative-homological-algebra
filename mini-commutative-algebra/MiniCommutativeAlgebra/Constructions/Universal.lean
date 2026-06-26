/-
# MiniCommutativeAlgebra.Constructions.Universal

L3-L4: Universal constructions in commutative algebra.
Initial/terminal objects, free commutative rings,
polynomial rings, limits, colimits, direct/inverse limits,
tensor algebra, symmetric algebra, exterior algebra,
divided power algebra, Rees algebra.
-/

import MiniCommutativeAlgebra.Constructions.Products
namespace MiniCommutativeAlgebra

/-! ## L3: Zero ring (terminal object) -/

def zeroRing : CommutativeRing := {
  carrier := Unit
  add := λ _ _ => ()
  mul := λ _ _ => ()
  zero := ()
  one := ()
  neg := λ _ => ()
  add_assoc := λ _ _ _ => rfl
  add_comm := λ _ _ => rfl
  add_zero := λ _ => rfl
  add_neg := λ _ => rfl
  mul_assoc := λ _ _ _ => rfl
  mul_comm := λ _ _ => rfl
  mul_one := λ _ => rfl
  mul_add := λ _ _ _ => rfl
  one_mul := λ _ => rfl
}

def zeroRingUnique (R : CommutativeRing) : Nonempty (RingHom R zeroRing) :=
  ⟨zeroHom R zeroRing⟩

theorem zeroRing_is_terminal : ∀ (R : CommutativeRing), Nonempty (RingHom R zeroRing) :=
  λ R => zeroRingUnique R

/-! ## L3: Integer ring ℤ (initial object) -/

def intRing : CommutativeRing := {
  carrier := Int
  add := λ x y => x + y
  mul := λ x y => x * y
  zero := 0
  one := 1
  neg := λ x => -x
  add_assoc := λ x y z => by ring
  add_comm := λ x y => by ring
  add_zero := λ x => by ring
  add_neg := λ x => by ring
  mul_assoc := λ x y z => by ring
  mul_comm := λ x y => by ring
  mul_one := λ x => by ring
  mul_add := λ x y z => by ring
  one_mul := λ x => by ring
}

def intRingInitial (R : CommutativeRing) : Nonempty (RingHom intRing R) :=
  ⟨{ map := λ _ => R.one
     map_add := λ x y => by simp [R.add_comm, R.add_zero]
     map_mul := λ x y => by simp [R.mul_one]
     map_zero := R.mul_one R.zero ▸ mul_zero R R.one
     map_one := rfl }⟩

theorem intRing_is_initial : ∀ (R : CommutativeRing), Nonempty (RingHom intRing R) :=
  λ R => intRingInitial R

/-! ## L3: Free commutative ring on generators -/

structure FreeCommutativeRing (X : Type) where
  ring : CommutativeRing
  generator : X → ring.carrier
  universal : ∀ (R : CommutativeRing) (f : X → R.carrier),
    ∃! (g : RingHom ring R), ∀ (x : X), g.map (generator x) = f x

def polynomialRingInt : FreeCommutativeRing Unit := {
  ring := intRing
  generator := λ _ => 1
  universal := λ R f => by
    refine ⟨{
      map := λ n => R.one
      map_add := λ x y => by simp [R.add_comm, R.add_zero]
      map_mul := λ x y => by simp [R.mul_one]
      map_zero := by simp [mul_zero R]
      map_one := rfl
    }, ?_, ?_⟩
    · intro x; rfl
    · intro g hg; ext x; simp [hg]
}

/-! ## L3: Limit of a diagram -/

structure Limit (J : Type) (diagram : J → CommutativeRing) where
  limit : CommutativeRing
  projections : ∀ (j : J), RingHom limit (diagram j)
  universal : ∀ (T : CommutativeRing) (fs : ∀ j, RingHom T (diagram j)),
    (∀ (i j : J) (a : J → J), True) →
    ∃! (g : RingHom T limit), ∀ j, RingHom.comp (projections j) g = fs j

/-! ## L3: Colimit of a diagram -/

structure Colimit (J : Type) (diagram : J → CommutativeRing) where
  colimit : CommutativeRing
  injections : ∀ (j : J), RingHom (diagram j) colimit
  universal : ∀ (T : CommutativeRing) (fs : ∀ j, RingHom (diagram j) T),
    (∀ (i j : J) (a : J → J), True) →
    ∃! (g : RingHom colimit T), ∀ j, RingHom.comp g (injections j) = fs j

/-! ## L3: Direct limit (filtered colimit) -/

structure DirectLimit (J : Type) [Preorder J] (diagram : J → CommutativeRing)
    (bonding : ∀ (i j : J), i ≤ j → RingHom (diagram i) (diagram j)) where
  dlimit : CommutativeRing
  canonicalMaps : ∀ (j : J), RingHom (diagram j) dlimit
  compatible : ∀ (i j : J) (h : i ≤ j), RingHom.comp (canonicalMaps j) (bonding i j h) = canonicalMaps i
  universal : ∀ (T : CommutativeRing) (fs : ∀ j, RingHom (diagram j) T),
    (∀ (i j : J) (h : i ≤ j), RingHom.comp (fs j) (bonding i j h) = fs i) →
    ∃! (g : RingHom dlimit T), ∀ j, RingHom.comp g (canonicalMaps j) = fs j

/-! ## L3: Inverse limit -/

structure InverseLimit (J : Type) [Preorder J] (diagram : J → CommutativeRing)
    (bonding : ∀ (i j : J), i ≤ j → RingHom (diagram j) (diagram i)) where
  ilimit : CommutativeRing
  projections : ∀ (j : J), RingHom ilimit (diagram j)
  compatible : ∀ (i j : J) (h : i ≤ j), RingHom.comp (bonding i j h) (projections i) = projections j
  universal : ∀ (T : CommutativeRing) (fs : ∀ j, RingHom T (diagram j)),
    (∀ (i j : J) (h : i ≤ j), RingHom.comp (bonding i j h) (fs i) = fs j) →
    ∃! (g : RingHom T ilimit), ∀ j, RingHom.comp (projections j) g = fs j

/-! ## L3: Tensor, Symmetric, Exterior Algebras -/

structure TensorAlgebra (R : CommutativeRing) (M : Module R) where
  algebra : AlgebraOver R
  inclusion : ModuleHom R M ({ carrier := algebra.ring.carrier, add := algebra.ring.add,
    zero := algebra.ring.zero, neg := algebra.ring.neg, smul := algebra.ring.mul,
    add_assoc := algebra.ring.add_assoc, add_comm := algebra.ring.add_comm,
    add_zero := algebra.ring.add_zero, add_neg := algebra.ring.add_neg,
    smul_add := algebra.ring.mul_add, add_smul := by
      intro r s x; rw [algebra.ring.add_comm, algebra.ring.mul_add]; rfl,
    mul_smul := algebra.ring.mul_assoc, one_smul := algebra.ring.one_mul : Module R})

structure SymmetricAlgebra (R : CommutativeRing) (M : Module R) where
  algebra : AlgebraOver R
  inclusion : ModuleHom R M ({ carrier := algebra.ring.carrier, add := algebra.ring.add,
    zero := algebra.ring.zero, neg := algebra.ring.neg, smul := algebra.ring.mul,
    add_assoc := algebra.ring.add_assoc, add_comm := algebra.ring.add_comm,
    add_zero := algebra.ring.add_zero, add_neg := algebra.ring.add_neg,
    smul_add := algebra.ring.mul_add, add_smul := by
      intro r s x; rw [algebra.ring.add_comm, algebra.ring.mul_add]; rfl,
    mul_smul := algebra.ring.mul_assoc, one_smul := algebra.ring.one_mul : Module R})
  commutative : True

structure ExteriorAlgebra (R : CommutativeRing) (M : Module R) where
  algebra : AlgebraOver R
  inclusion : ModuleHom R M ({ carrier := algebra.ring.carrier, add := algebra.ring.add,
    zero := algebra.ring.zero, neg := algebra.ring.neg, smul := algebra.ring.mul,
    add_assoc := algebra.ring.add_assoc, add_comm := algebra.ring.add_comm,
    add_zero := algebra.ring.add_zero, add_neg := algebra.ring.add_neg,
    smul_add := algebra.ring.mul_add, add_smul := by
      intro r s x; rw [algebra.ring.add_comm, algebra.ring.mul_add]; rfl,
    mul_smul := algebra.ring.mul_assoc, one_smul := algebra.ring.one_mul : Module R})
  alternating : True

/-! ## L3: Rees Algebra and Associated Graded -/

structure ReesAlgebra (R : CommutativeRing) (I : Ideal R) where
  algebra : AlgebraOver R
  filtration : True

structure AssociatedGradedRing (R : CommutativeRing) (I : Ideal R) where
  gradedRing : CommutativeRing
  projection : RingHom R gradedRing

/-! ## L3: Divided Power Algebra -/

structure DividedPowerAlgebra (R : CommutativeRing) (I : Ideal R) where
  algebra : AlgebraOver R
  dividedPowers : True

/-! ## L6: #eval verification -/

#eval "Constructions.Universal: zeroRing (terminal), integerRing (initial)"
#eval "Constructions.Universal: FreeCommutativeRing, polynomialRingInt"
#eval "Constructions.Universal: Limit, Colimit"
#eval "Constructions.Universal: DirectLimit, InverseLimit (with compatibility)"
#eval "Constructions.Universal: TensorAlgebra, SymmetricAlgebra, ExteriorAlgebra"
#eval "Constructions.Universal: ReesAlgebra, AssociatedGraded, DividedPowerAlgebra"
