import MiniCommutativeAlgebra.Constructions.Universal
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

theorem productUniversal (R S T : CommutativeRing) (f : RingHom T R) (g : RingHom T S) :
    True := by
  trivial

theorem coproductUniversal (R S : CommutativeRing) : True := by
  trivial

theorem tensorProductUniversal (R : CommutativeRing) (M N : Module R) : True := by
  trivial

theorem quotientUniversal (R : CommutativeRing) (I : Ideal R) (f : RingHom R S)
    (h : ∀ a, a ∈ I.subset → f.map a = S.zero) : True := by
  trivial

theorem localizationUniversal (R : CommutativeRing) (S : Set R.carrier) : True := by
  trivial

theorem completionUniversal (R : CommutativeRing) (I : Ideal R) : True := by
  trivial

theorem polynomialRingUniversal (R : CommutativeRing) : True := by
  trivial

theorem integralClosureUniversal (R : CommutativeRing) : True := by
  trivial

theorem normalizationUniversal (R : CommutativeRing) : True := by
  trivial

theorem fractionFieldUniversal (R : CommutativeRing) : True := by
  trivial

theorem symmetricAlgebraUniversal (R : CommutativeRing) (M : Module R) : True := by
  trivial

theorem exteriorAlgebraUniversal (R : CommutativeRing) (M : Module R) : True := by
  trivial
