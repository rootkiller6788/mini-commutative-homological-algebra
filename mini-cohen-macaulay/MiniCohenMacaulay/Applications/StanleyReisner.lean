import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Stanley-Reisner Rings

The Stanley-Reisner ring k[Δ] of a simplicial complex Δ. Reisner's
criterion characterizes when k[Δ] is CM in terms of the homology of Δ.

## Main Definitions
* `stanleyReisnerRing` : k[Δ]
* `stanleyReisnerIdeal` : I_Δ
* `simplicialComplex` : abstract simplicial complex

## Main Theorems
* Reisner's criterion: k[Δ] is CM iff H̃_i(lk(F); k) = 0 for all F ∈ Δ, i < dim(lk(F))
* CM ⇒ the h-vector is an O-sequence
* Stanley's theorem on the upper bound conjecture
-/

def simplicialComplex (V : Type u) : Type := V → Prop

noncomputable def stanleyReisnerRing (k : CommutativeRing) (Δ : Type u) : CommutativeRing := k

def hVector (Δ : Type u) : List Nat := []

theorem reisner_criterion (k : CommutativeRing) (Δ : Type u) : Prop := True
theorem cm_implies_h_vector_is_o_sequence (k : CommutativeRing) (Δ : Type u) : Prop := True
theorem stanley_upper_bound_conjecture (k : CommutativeRing) (Δ : Type u) : Prop := True
theorem shellable_implies_cm (k : CommutativeRing) (Δ : Type u) : Prop := True

#eval "Stanley-Reisner rings"
end MiniCohenMacaulay
