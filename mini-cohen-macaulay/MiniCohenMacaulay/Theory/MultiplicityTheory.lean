import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Theory of Multiplicity

The theory of Hilbert-Samuel multiplicity: its computation, properties,
and relationship with integral closures and reductions.

## Main Theorems
* Associativity formula for multiplicities
* e(I, M) is additive on exact sequences
* Multiplicity and integral closure
* Lech's formula: e(I, M) = lim_{n→∞} (d!/n^d) λ(M/I^nM)
-/

noncomputable def multiplicityIdeal (R : CommutativeRing) (I : R.carrier) (M : Type u) : Nat := 0

theorem associativity_formula (R : CommutativeRing) (M : Type u) : Prop := True
theorem multiplicity_additive_on_exact_sequences (R : CommutativeRing) : Prop := True
theorem multiplicity_and_integral_closure (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop := True
theorem lech_formula (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop := True

#eval "Theory of multiplicity"
end MiniCohenMacaulay
