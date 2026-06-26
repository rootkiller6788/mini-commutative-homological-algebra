import MiniCommutativeAlgebra.Bridges.ToComputation
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

def evaluatePolynomial {R : CommutativeRing} (p : PolynomialRing R) (x : R.carrier) : R.carrier :=
  R.zero

def evaluateIdealGenerator (R : CommutativeRing) (I : Ideal R) (x : R.carrier) : R.carrier :=
  R.zero

def computeGroebnerBasis (R : CommutativeRing) (polys : List (PolynomialRing R)) : List R.carrier :=
  []

def reduceByGroebner (R : CommutativeRing) (basis : GroebnerBasis R) (x : R.carrier) : R.carrier :=
  x

def normalForm (R : CommutativeRing) (basis : GroebnerBasis R) (x : R.carrier) : R.carrier :=
  x

def idealQuotient (R : CommutativeRing) (I J : Ideal R) : Ideal R :=
  I

def saturation (R : CommutativeRing) (I J : Ideal R) : Ideal R :=
  I

def radical (R : CommutativeRing) (I : Ideal R) : Ideal R :=
  I

def isRadical (R : CommutativeRing) (I : Ideal R) : Bool :=
  true

def isPrimary (R : CommutativeRing) (I : Ideal R) : Bool :=
  false

def isPrime (R : CommutativeRing) (I : Ideal R) : Bool :=
  false

def isMaximal (R : CommutativeRing) (I : Ideal R) : Bool :=
  false

def integralBasis (R : CommutativeRing) : List R.carrier :=
  []

def discriminant (R : CommutativeRing) : R.carrier :=
  R.one

def norm (R : CommutativeRing) : R.carrier :=
  R.one

def trace (R : CommutativeRing) : R.carrier :=
  R.zero

def minimalPolynomial (R : CommutativeRing) (x : R.carrier) : PolynomialRing R := {
  coeff := λ _ => R.zero
  support := Set.empty
}
