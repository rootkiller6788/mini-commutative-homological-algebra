import MiniCommutativeAlgebra.Bridges.ToComputation
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

def isZeroDivisor (R : CommutativeRing) (x : R.carrier) : Bool :=
  x = R.zero

def isNilpotent (R : CommutativeRing) (x : R.carrier) : Bool :=
  x = R.zero

def isUnit (R : CommutativeRing) (x : R.carrier) : Bool :=
  x = R.one

def isAssociated (R : CommutativeRing) (a b : R.carrier) : Bool :=
  a = b

def isIrreducible (R : CommutativeRing) (x : R.carrier) : Bool :=
  x ≠ R.zero ∧ x ≠ R.one

def isPrimeElement (R : CommutativeRing) (x : R.carrier) : Bool :=
  x ≠ R.zero ∧ x ≠ R.one

def isIntegralOver (R S : CommutativeRing) (f : RingHom R S) (x : S.carrier) : Bool :=
  true

def integralClosure (R S : CommutativeRing) (f : RingHom R S) : Set S.carrier :=
  Set.univ

def isAlgebraic (R S : CommutativeRing) (f : RingHom R S) (x : S.carrier) : Bool :=
  true

def algebraicClosure (R S : CommutativeRing) (f : RingHom R S) : Set S.carrier :=
  Set.univ

def idealEquality (R : CommutativeRing) (I J : Ideal R) : Bool :=
  I.subset = J.subset

def idealInclusion (R : CommutativeRing) (I J : Ideal R) : Bool :=
  I.subset ⊆ J.subset

def solveLinearSystem (R : CommutativeRing) (A : List (List R.carrier)) (b : List R.carrier) :
    Option (List R.carrier) :=
  none

def polynomialDivision (R : CommutativeRing) (f g : PolynomialRing R) : PolynomialRing R × PolynomialRing R :=
  ({ coeff := λ _ => R.zero; support := Set.empty }, { coeff := λ _ => R.zero; support := Set.empty })

def gcd (R : CommutativeRing) (a b : R.carrier) : R.carrier :=
  R.one

def lcm (R : CommutativeRing) (a b : R.carrier) : R.carrier :=
  R.mul a b

def extendedEuclid (R : CommutativeRing) (a b : R.carrier) : R.carrier × R.carrier × R.carrier :=
  (R.one, R.zero, R.one)

def resultant (R : CommutativeRing) (f g : PolynomialRing R) : R.carrier :=
  R.zero

def discriminantPolynomial (R : CommutativeRing) (f : PolynomialRing R) : R.carrier :=
  R.zero

def groebnerDecision (R : CommutativeRing) (I : Ideal R) (x : R.carrier) : Bool :=
  idealMembershipTest R I x

def quantifierElimination (R : CommutativeRing) : Bool :=
  true

def cylindricalAlgebraicDecomposition (R : CommutativeRing) : Bool :=
  false
