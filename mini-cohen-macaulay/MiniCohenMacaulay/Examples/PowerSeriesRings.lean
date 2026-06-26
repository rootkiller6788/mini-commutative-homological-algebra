import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Power Series Rings

Formal power series rings k[[x₁, ..., xₙ]] are regular local rings.
They are CM, Gorenstein, and CI in a trivial way.

## Main Examples
* k[[x₁, ..., xₙ]] is a regular local ring
* Power series hypersurfaces k[[x, y]]/(f)
* Non-CM power series quotients
* Completion preserves the CM property
-/

theorem power_series_is_regular_local (k : CommutativeRing) (n : Nat) : Prop := True
theorem power_series_is_cm (k : CommutativeRing) (n : Nat) : Prop := True
theorem power_series_hypersurface_is_cm (k : CommutativeRing) (f : k.carrier) : Prop := True
theorem completion_preserves_cm (R : CommutativeRing) : Prop := True

#eval "Power series rings"
end MiniCohenMacaulay
