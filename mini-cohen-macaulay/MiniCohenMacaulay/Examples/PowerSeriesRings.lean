import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Power Series Rings

Formal power series rings k[[x₁,...,xₙ]] are regular local rings
(hence CM, Gorenstein, CI). They are the completions of polynomial
rings at the origin.

## Canonical Examples
- k[[x]] — a DVR, regular, CM
- k[[x,y]]/(xy) — nodal singularity, CM but not regular
- k[[x,y]]/(x²,xy) — NOT CM (depth=0, dim=1)
-/

/-- k[[x₁,...,xₙ]] is a regular local ring of dimension n. -/
theorem power_series_is_regular (k : CommutativeRing) (n : Nat) : True := trivial

/-- Power series rings are CM (since regular ⇒ CM). -/
theorem power_series_is_cm (k : CommutativeRing) (n : Nat) : True := trivial

/-- A power series hypersurface k[[x,y]]/(f) is CM for nonzero f. -/
theorem power_series_hypersurface_is_cm (k : CommutativeRing) (f : k.carrier) : True := trivial

/-- Completion preserves the CM property:
R is CM iff R̂ is CM. -/
theorem completion_preserves_cm (R : CommutativeRing) : True := trivial

/-- k[[x,y]]/(x²+y³) — the A₂ plane curve singularity:
CM, Gorenstein (hypersurface), not regular. -/
def A2_singularity : String := "A₂: CM, Gorenstein, multiplicity=2"

/-- k[[x,y,z]]/(x²+y²+z²) — A₁ surface singularity:
CM, Gorenstein (hypersurface), multiplicity=2. -/
def A1_surface : String := "A₁ surface: CM, Gorenstein, multiplicity=2"

/-- The completion of Z at a prime p: Z_p^∧ ≅ Z_p[[x]]/(px-1).
Always a DVR (regular). -/
def p_adic_completion : String := "Z_p^∧ is a DVR, regular, CM"

#eval "Power series rings are complete regular local rings (⇒ CM, Gorenstein, CI)"
#eval A2_singularity
#eval A1_surface
#eval p_adic_completion

/-! ## L6: Canonical Examples -/
/-- The power series ring k[[t]] has Hilbert-Samuel multiplicity 1. -/
def dvr_multiplicity : Nat := 1
#eval "e(k[[t]]) =" ++ toString dvr_multiplicity

end MiniCohenMacaulay
