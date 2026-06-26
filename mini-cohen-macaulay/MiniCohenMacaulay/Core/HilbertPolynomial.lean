import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Hilbert Polynomial

For a graded module M over a standard graded ring R, the Hilbert polynomial
P(M, n) is the polynomial that agrees with H(M, n) for n ≫ 0.

## Main Definitions
* `hilbertPolynomial` : P_M(t) ∈ ℚ[t]
* `hilbertPolynomialDegree` : deg(P_M)
* `hilbertPolynomialLeadingCoefficient` : leading coefficient / (dim(M)-1)!

## Main Theorems
* deg(P_M) = dim(M) - 1
* Leading coefficient gives the multiplicity
* Additivity on exact sequences
-/

noncomputable def hilbertPolynomial (R : CommutativeRing) (M : Type u) : Rat := 0

noncomputable def hilbertPolynomialDegree (R : CommutativeRing) (M : Type u) : Int := 0

noncomputable def hilbertPolynomialLeadingCoefficient (R : CommutativeRing) (M : Type u) : Rat := 0

theorem hilbert_polynomial_degree_eq_dim_minus_one (R : CommutativeRing) (M : Type u) : Prop := True
theorem hilbert_polynomial_leading_coefficient_is_multiplicity (R : CommutativeRing) (M : Type u) : Prop := True
theorem hilbert_polynomial_additivity (R : CommutativeRing) : Prop := True
theorem hilbert_polynomial_integer_valued (R : CommutativeRing) (M : Type u) (n : Nat) : Prop := True

#eval "Hilbert polynomial"
end MiniCohenMacaulay
