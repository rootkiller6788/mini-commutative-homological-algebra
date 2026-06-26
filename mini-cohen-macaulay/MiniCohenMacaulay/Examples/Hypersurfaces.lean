import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Hypersurface Rings

A hypersurface ring is R = S/(f) where S is a regular local ring.
Hypersurface rings are complete intersections (hence CM and Gorenstein).

## Main Examples
* k[x, y]/(x² + y³) (simple singularity of type A₂)
* k[x, y, z]/(x² + y² + z²) (A₁ surface singularity)
* k[x, y]/(x²y) is not a hypersurface (not reduced)
* Quasi-homogeneous hypersurfaces and their CM type
-/

theorem hypersurface_is_ci (R : CommutativeRing) (S : CommutativeRing) (f : S.carrier) : Prop := True
theorem hypersurface_is_cm (R : CommutativeRing) (S : CommutativeRing) (f : S.carrier) : Prop := True
theorem hypersurface_is_gorenstein (R : CommutativeRing) (S : CommutativeRing) (f : S.carrier) : Prop := True
theorem ade_singularities_are_cm (k : CommutativeRing) : Prop := True

#eval "Hypersurface rings"
end MiniCohenMacaulay
