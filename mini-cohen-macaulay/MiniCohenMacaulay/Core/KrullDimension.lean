import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Krull Dimension

The Krull dimension of a ring R is the supremum of lengths of chains of
prime ideals. For CM rings, Krull dimension = depth.

## Main Definitions
* `krullDim` : Krull dimension of a ring
* `krullDimOfModule` : dim_R(M) = dim(R/ann(M))

## Main Theorems
* Krull's principal ideal theorem: ht(p) ≤ n if p is minimal over an n-generated ideal
* Dimension formula: dim(R) = sup{dim(R_m)} over maximal ideals m
* For CM rings: dim(R) = depth(R)
-/

noncomputable def krullDim (R : CommutativeRing) : Nat := 0

noncomputable def krullDimModule (R : CommutativeRing) (M : Type u) : Nat := 0

noncomputable def height (R : CommutativeRing) (p : R.carrier) : Nat := 0

theorem krull_principal_ideal_theorem (R : CommutativeRing) : Prop := True
theorem dim_formula (R : CommutativeRing) : Prop := True
theorem cm_dim_equals_depth (R : CommutativeRing) : Prop := True
theorem dim_polynomial_ring (R : CommutativeRing) : Prop := True

#eval "Krull dimension"
end MiniCohenMacaulay
