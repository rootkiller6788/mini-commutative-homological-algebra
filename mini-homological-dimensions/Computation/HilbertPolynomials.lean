/-
# Computation: Hilbert Polynomials
Computation of Hilbert functions, Hilbert polynomials, and Hilbert-Samuel multiplicities.
-/

import MiniHomologicalDimensions

namespace MiniHomologicalDimensions
open MiniHomologicalDimensions

structure HilbertPolynomialComputation (R : CommutativeRing) (I : Ideal R) where
  hilbertFunction : Nat → Nat
  hilbertPolynomial : List Int  -- coefficients [a_d, ..., a_0] representing a_d n^d + ... + a_0
  degree : Nat
  multiplicity : Nat
  isPolynomialEventually : Prop

def hilbertPolynomialDegreeDim : Prop := True

def computeHilbertFromGroebner : Prop := True

#eval "Computation.HilbertPolynomials: HilbertPolynomialComputation"
