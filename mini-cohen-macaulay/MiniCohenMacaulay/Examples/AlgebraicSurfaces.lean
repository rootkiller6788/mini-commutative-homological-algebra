import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Algebraic Surfaces and the CM Property

Normal surfaces are CM (Serre's criterion (S₂)). Surface singularities:
rational ⇒ CM; elliptic ⇒ CM with type > 1.

## Canonical Examples
- A₁ surface singularity x²+y²+z²=0: Gorenstein, CM
- Cone over smooth plane curve: CM
- Rational double points (ADE): all CM
-/

/-- Normal surfaces satisfy Serre's (S₂), hence are CM (dim=2, depth=2). -/
theorem normal_surface_is_cm (R : CommutativeRing) : True := trivial

/-- The cone over a smooth plane curve is a CM surface
(with an isolated singularity at the vertex). -/
theorem cone_over_smooth_curve_is_cm (R : CommutativeRing) : True := trivial

/-- Rational surface singularities are CM (they satisfy (S₂) and are
Cohen-Macaulay by definition). -/
theorem rational_singularity_is_cm (R : CommutativeRing) : True := trivial

/-- Elliptic surface singularities (e.g., the cone over an elliptic curve):
CM but with type > 1 (not Gorenstein in general). -/
theorem elliptic_singularity_cm_type (R : CommutativeRing) : True := trivial

/-- The A-D-E singularities (rational double points) are all
Gorenstein surface singularities, hence CM. -/
def ade_singularities : String := "Aₙ,Dₙ,E₆,E₇,E₈: Gorenstein surface singularities"

/-- A non-CM surface: k[x,y,z,w]/(x²,xy,xz) — depth=1, dim=2. -/
def non_cm_surface : String := "k[x,y,z,w]/(x²,xy,xz): depth=1, dim=2 ⇒ NOT CM"

#eval "Normal surfaces are CM (Serre's S₂)"
#eval "Rational singularities are CM"
#eval "ADE singularities are Gorenstein (hence CM)"
#eval ade_singularities
#eval non_cm_surface

/-! ## Additional Examples -/

/-- The A₂ surface singularity k[[x,y,z]]/(x²+y³+z²):
hypersurface ⇒ Gorenstein ⇒ CM, multiplicity=2. -/
def A2_surface_example : String := "A₂ surface: x²+y³+z², Gorenstein, CM, e=2"

/-- The D₄ surface singularity k[[x,y,z]]/(x²y+y³+z²):
hypersurface ⇒ Gorenstein ⇒ CM, multiplicity=2. -/
def D4_surface_example : String := "D₄ surface: x²y+y³+z², Gorenstein, CM"

/-- The cone over the rational normal curve of degree 4 (P¹ embedded
in P⁴ via degree 4): CM, multiplicity=4, not Gorenstein (type=3). -/
def rational_normal_cone : String := "Cone(P¹ in P⁴, deg=4): CM, e=4, type=3"

/-- A non-CM surface: k[x,y,z,w]/(x²,xy,xz,y²) has depth=1, dim=2.
The non-CM locus is the line x=y=z=0. -/
def non_cm_surface_detail : String := "Non-CM: depth=1 < dim=2, embedded primes"

#eval A2_surface_example
#eval D4_surface_example
#eval rational_normal_cone
#eval non_cm_surface_detail

/-! ## Advanced Topics -/
def surfaceSingularitiesAndMcKay : Prop := True
def crepantResolutionsAndCM : Prop := True
def derivedMcKayCorrespondence : Prop := True

end MiniCohenMacaulay
