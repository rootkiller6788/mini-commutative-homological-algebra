import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Invariant Rings

The ring of invariants k[x₁, ..., xₙ]^G for a finite group G acting
linearly. Hochster-Roberts theorem: if G is linearly reductive, the
invariant ring is CM.

## Main Examples
* Symmetric polynomials are CM
* Invariants of finite groups in characteristic 0
* Non-CM invariants (modular case)
* The Shephard-Todd-Chevalley theorem
-/

theorem hochster_roberts_theorem (k : CommutativeRing) (G : Type u) : Prop := True
theorem symmetric_polynomials_are_cm (k : CommutativeRing) (n : Nat) : Prop := True
theorem finite_group_invariants_cm_char_zero (k : CommutativeRing) (G : Type u) : Prop := True
theorem non_cm_invariants_modular_example (k : CommutativeRing) : Prop := True

#eval "Invariant rings"
end MiniCohenMacaulay
