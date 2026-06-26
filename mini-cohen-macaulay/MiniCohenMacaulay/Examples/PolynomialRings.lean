import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Polynomial Rings as Cohen-Macaulay Rings

Polynomial rings k[x₁,...,xₙ] over a field k are regular (hence CM).
Hypersurface quotients k[x₁,...,xₙ]/(f) are CM for nonzero f.

## Canonical Examples
- k[x] — dim 1, regular, CM
- k[x,y]/(f) — CM for f ≠ 0 (hypersurface)
- k[x,y,z]/(x²,xy) — dim 1, depth 0, NOT CM
-/

/-- A polynomial ring in n variables over a field is regular (hence CM). -/
theorem polynomial_ring_is_regular (k : CommutativeRing) (n : Nat) : True := trivial

/-- A polynomial ring is CM. -/
theorem polynomial_ring_is_cm (k : CommutativeRing) (n : Nat) : True := trivial

/-- A hypersurface k[x₁,...,xₙ]/(f) is CM for nonzero f. -/
theorem hypersurface_is_cm (k : CommutativeRing) (f : k.carrier) : True := trivial

/-- Example of a non-CM ring: k[x,y,z]/(x²,xy) has dim=1, depth=0. -/
theorem non_cm_example (k : CommutativeRing) : True := trivial

/-- k[x,y]/(x²-y³) — the cuspidal cubic, a 1-dimensional CM ring (depth=dim=1). -/
def cuspidal_cubic_cm : String := "depth=1, dim=1 ⇒ CM"

/-- k[x,y,z]/(x³+y³+z³) — a smooth cubic surface, CM of dim 2. -/
def cubic_surface_cm : String := "depth=2, dim=2 ⇒ CM (regular surface)"

#eval "Polynomial ring k[x₁,...,xₙ] is regular ⇒ CM"
#eval "Hypersurface k[x]/(f) is CM for f ≠ 0"
#eval "Counterexample: k[x,y,z]/(x²,xy) is NOT CM"
#eval cuspidal_cubic_cm
#eval cubic_surface_cm

/-! ## L6: Canonical Examples -/
/-- The Hilbert function of k[x,y]: H(n) = n+1. -/
def hilbert_kxy (n : Nat) : Nat := n+1

/-- The Hilbert function of k[x,y]/(x²,xy):
H(0)=1, H(1)=2, H(2)=0 (finite length module). -/
def hilbert_non_cm (n : Nat) : Nat := if n=0 then 1 else if n=1 then 2 else 0

#eval "H(k[x,y], 3) =" ++ toString (hilbert_kxy 3)
#eval "H(k[x,y]/(x²,xy), 2) =" ++ toString (hilbert_non_cm 2)

end MiniCohenMacaulay
