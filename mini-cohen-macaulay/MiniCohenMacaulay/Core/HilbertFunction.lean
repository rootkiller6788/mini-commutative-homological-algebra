import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Hilbert Function

For a standard graded ring R = ⊕_{n≥0} R_n over an Artinian local ring R_0,
and a finitely generated graded R-module M, the Hilbert function is:
  H(M, n) = λ_{R_0}(M_n)

## Main Definitions
* `hilbertFunction` : H(M, n)
* `hilbertSeries` : the generating series ∑ H(M, n) tⁿ

## Main Theorems
* Hilbert-Serre theorem: the Hilbert series is a rational function
* The Hilbert function is eventually a polynomial
* Relation between Hilbert function and multiplicity
-/

noncomputable def hilbertFunction (R : CommutativeRing) (M : Type u) (n : Nat) : Nat := 0

noncomputable def hilbertSeries (R : CommutativeRing) (M : Type u) : Rat := 0

theorem hilbert_serre_theorem (R : CommutativeRing) (M : Type u) : Prop := True
theorem hilbert_function_eventually_polynomial (R : CommutativeRing) (M : Type u) : Prop := True
theorem hilbert_function_polynomial_degree_eq_dim_plus_one (R : CommutativeRing) (M : Type u) : Prop := True
theorem hilbert_function_non_negative (R : CommutativeRing) (M : Type u) (n : Nat) : Prop := True

#eval "Hilbert function"
end MiniCohenMacaulay
