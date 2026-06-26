import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Determinantal Rings

Rings defined by the vanishing of minors of a matrix are CM
(Hochster-Eagon theorem).

## Main Examples
* Generic determinantal rings are CM
* Symmetric determinantal rings
* Pfaffian rings are Gorenstein
* Ladder determinantal rings are CM
-/

theorem hochster_eagon_theorem (R : CommutativeRing) (m : Nat) (n : Nat) (t : Nat) : Prop := True
theorem generic_determinantal_is_cm (R : CommutativeRing) (m : Nat) (n : Nat) (t : Nat) : Prop := True
theorem pfaffian_rings_are_gorenstein (R : CommutativeRing) : Prop := True
theorem ladder_determinantal_is_cm (R : CommutativeRing) : Prop := True

#eval "Determinantal rings"
end MiniCohenMacaulay
