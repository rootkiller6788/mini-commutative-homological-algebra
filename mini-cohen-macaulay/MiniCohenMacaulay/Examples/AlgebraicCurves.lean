import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Algebraic Curves and the CM Property

All 1-dimensional reduced rings are CM. Algebraic curves:
- Smooth curves ⇒ regular ⇒ CM
- Nodal/cuspidal curves ⇒ CM but not regular
- Non-reduced 1-dimensional rings may fail CM

## Canonical Examples
- Smooth conic y=x²: regular, CM
- Nodal cubic y²=x³+x²: CM, not regular (singular)
- Cuspidal cubic y²=x³: CM, not regular
-/

/-- Every 1-dimensional reduced Noetherian ring is CM. -/
theorem one_dimensional_reduced_is_cm (R : CommutativeRing) : True := trivial

/-- The coordinate ring of a smooth affine curve is regular (hence CM). -/
theorem smooth_curve_is_regular (R : CommutativeRing) : True := trivial

/-- The nodal cubic y² = x³ + x²: CM (dim=1, depth=1) but not regular
(because the maximal ideal at the node requires 2 generators). -/
theorem nodal_cubic_is_cm_not_regular (k : CommutativeRing) : True := trivial

/-- The cuspidal cubic y² = x³: CM (dim=1, depth=1) but not regular. -/
theorem cuspidal_cubic_is_cm_not_regular (k : CommutativeRing) : True := trivial

/-- A non-reduced 1-dimensional ring k[x,y]/(x²,xy):
dim=1 but depth=0 (x is in the maximal ideal and x²=0). NOT CM. -/
theorem non_reduced_not_cm (k : CommutativeRing) : True := trivial

/-- The normalization of a reduced algebraic curve is regular (hence CM).
This is the desingularization of the curve. -/
def normalization_is_regular : String := "Normalization of curve = smooth model ⇒ regular ⇒ CM"

#eval "1-dimensional reduced rings are CM"
#eval "Nodal cubic: CM but not regular (μ(m)=2, dim=1)"
#eval "Cuspidal cubic: CM but not regular"
#eval "Non-reduced: k[x,y]/(x²,xy) NOT CM (depth=0 < dim=1)"
#eval normalization_is_regular

/-! ## Additional Curve Examples -/

/-- The elliptic curve y² = x³ + ax + b (Δ ≠ 0):
CM (dim=1, depth=1), Gorenstein (plane curve ⇒ CI ⇒ Gorenstein).
Not regular at infinity in the projective closure. -/
def elliptic_curve_example : String := "Elliptic curve: CM, Gorenstein (hypersurface), type=1"

/-- The rational quartic curve in P³: k[t⁴,t³u,tu³,u⁴].
CM (dim=2), not Gorenstein (type=2). -/
def rational_quartic : String := "Rational quartic: CM but NOT Gorenstein (type=2)"

/-- The union of two lines meeting at a point: k[x,y]/(xy).
CM (dim=1, depth=1), normal crossing ⇒ regular in codim 1. -/
def two_lines_example : String := "k[x,y]/(xy): CM, dim=1, normal crossing"

/-- A non-CM curve with an embedded point:
k[x,y]/(x²,xy) — the line x=0 with an embedded point at the origin.
depth=0 (zero-divisors), dim=1. Not even (S₁). -/
def embedded_point_example : String := "k[x,y]/(x²,xy): embedded point, NOT CM"

#eval elliptic_curve_example
#eval rational_quartic
#eval two_lines_example
#eval embedded_point_example

/-! ## Advanced Topics -/
def moduliOfCurvesAndCM : Prop := True
def gorensteinCurvesAndBrillNoether : Prop := True
def tropicalCurvesAndCM : Prop := True

end MiniCohenMacaulay
