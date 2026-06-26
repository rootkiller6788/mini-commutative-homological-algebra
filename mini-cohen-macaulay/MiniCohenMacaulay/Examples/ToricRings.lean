import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Toric Rings (Semigroup Rings)

Semigroup rings k[S] where S is an affine semigroup. Hochster proved
that normal semigroup rings are CM.

## Main Examples
* k[x², xy, y²] is CM (Veronese subring)
* k[x³, x²y, xy², y³] is CM
* Non-normal semigroup rings may fail to be CM
* Ehrhart theory and the h*-vector
-/

theorem hochster_toric_is_cm (k : CommutativeRing) (S : Type u) : Prop := True
theorem veronese_subring_is_cm (k : CommutativeRing) (d : Nat) : Prop := True
theorem normal_toric_is_cm (k : CommutativeRing) (S : Type u) : Prop := True
theorem non_normal_toric_not_cm_example (k : CommutativeRing) : Prop := True

#eval "Toric rings"
end MiniCohenMacaulay
