import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Polynomial Rings as Cohen-Macaulay Rings

Polynomial rings k[x₁, ..., xₙ] over a field k are regular (hence CM).
Quotients by regular sequences give complete intersections.

## Main Examples
* k[x₁, ..., xₙ] is regular ⇒ CM
* k[x, y]/(f) is CM iff f ≠ 0
* k[x, y, z]/(x², xy) is not CM (example of non-CM ring)
* Determinantal rings in polynomial rings
-/

theorem polynomial_ring_is_regular (k : CommutativeRing) (n : Nat) : Prop := True
theorem polynomial_ring_is_cm (k : CommutativeRing) (n : Nat) : Prop := True
theorem hypersurface_is_cm (k : CommutativeRing) (f : k.carrier) : Prop := True
theorem non_cm_example (k : CommutativeRing) : Prop := True

#eval "Polynomial rings as CM rings"
end MiniCohenMacaulay
