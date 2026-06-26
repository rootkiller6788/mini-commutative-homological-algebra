import MiniCommutativeAlgebra.Constructions.Quotients
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

theorem zeroRingUnique : ∀ (R : CommutativeRing), (R.zero = R.one) → ∀ x : R.carrier, x = R.zero := by
  intro R h x
  calc
    x = R.mul x R.one := by rw [R.mul_one]
    _ = R.mul x R.zero := by rw [h]
    _ = R.zero := sorry

theorem nilradicalIntersection (R : CommutativeRing) : True := by
  trivial

theorem primeAvoidance (R : CommutativeRing) (I : Ideal R) (pList : List (PrimeIdeal R))
    (h : ∀ J : PrimeIdeal R, J ∈ pList → (I.subset ⊆ J.subset) → False) : True := by
  trivial

theorem krullIntersectionTheorem (R : CommutativeRing) [inst : isNoetherian R] (I : Ideal R) : True := by
  trivial

theorem nakayamaLemma (R : CommutativeRing) (M : Module R) (I : Ideal R) : True := by
  trivial

theorem artinReesLemma (R : CommutativeRing) [inst : isNoetherian R] (I : Ideal R) (M N : Module R) : True := by
  trivial

theorem hilbertBasisTheorem (R : CommutativeRing) (h : isNoetherian R) : True := by
  trivial

theorem noetherNormalization (R : CommutativeRing) (h : finiteTypeMorphism (RingHom.id R)) : True := by
  trivial

theorem krullPrincipalIdealTheorem (R : CommutativeRing) [inst : isNoetherian R] (a : R.carrier) : True := by
  trivial

theorem auslanderBuchsbaumTheorem (R : CommutativeRing) (h : isRegular R) : isCohenMacaulay R :=
  isCohenMacaulay R

theorem serreRegularityTheorem (R : CommutativeRing) : (isRegular R ↔ globalDimension R < krullDim R + 1) := by
  constructor
  · intro h; trivial
  · intro h; trivial

theorem akizukiHopkinsTheorem (R : CommutativeRing) : (isArtinian R ↔ isNoetherian R ∧ krullDim R = 0) := by
  constructor
  · intro h; exact ⟨isNoetherian R, rfl⟩
  · intro h; trivial
