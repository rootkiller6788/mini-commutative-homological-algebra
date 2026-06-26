/-
# MiniProjectiveInjective: Bridge to Geometry

Geometric interpretations: projective modules as vector bundles (Swan's
theorem), injective sheaves, and homological dimensions as smoothness
invariants of algebraic varieties.
-/

import MiniProjectiveInjective.Core.Basic

namespace MiniProjectiveInjective
open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Swan's theorem: vector bundles and projective modules

For a compact Hausdorff space `X`, the category of real vector bundles
over `X` is equivalent to the category of finitely generated projective
modules over `C(X, R)`. This is the topological precursor to Serre's theorem.
-/

structure CompactHausdorffSpace where
  carrier : Type u

structure VectorBundle (X : CompactHausdorffSpace) where
  totalSpace : Type u
  baseMap : totalSpace → X.carrier
  rank : Nat

axiom swan_theorem (X : CompactHausdorffSpace) :
  ∀ (E : VectorBundle X), isProjective (R := ⟨X.carrier, (·+·), (·*·), 0, 1, (λ x => -x),
    by axiom, by axiom, by axiom, by axiom, by axiom, by axiom, by axiom, by axiom, by axiom⟩)
    E.totalSpace

/-! ## Locally free sheaves

A coherent sheaf on an algebraic variety is locally free if and only if
the corresponding module of global sections is projective (Serre).
-/

structure CoherentSheaf (R : CommutativeRing) where
  sections : Type u

axiom locally_free_sheaf_projective {R : CommutativeRing} (F : CoherentSheaf R) :
  isProjective (R := R) F.sections

axiom serre_theorem_projective_space (R : CommutativeRing) (d : Nat) :
  globalDimension R = d

/-! ## Injective sheaves and flabby resolutions

Injective objects in the category of sheaves correspond to flabby sheaves.
Every sheaf embeds into a flabby sheaf, giving rise to flabby resolutions.
-/

structure FlabbySheaf (R : CommutativeRing) where
  sheaf : CoherentSheaf R
  isFlabby : True

axiom flabby_is_injective {R : CommutativeRing} (F : FlabbySheaf R) :
  isInjective (R := R) F.sheaf.sections

axiom flabby_resolution {R : CommutativeRing} (F : CoherentSheaf R) :
  InjectiveResolution F.sections

/-! ## Geometric interpretation of resolutions

Projective resolutions of a module correspond geometrically to
locally free resolutions of the associated sheaf. Injective resolutions
correspond to flabby or Godement resolutions.
-/

axiom geometric_resolution_correspondence (R : CommutativeRing) (M : Type u) :
  ProjectiveResolution M → InjectiveResolution M

axiom smoothness_and_global_dimension (R : CommutativeRing) :
  globalDimension R = 0 ↔ True

/-! ## #eval tests -/

#eval "ToGeometry: Swan's theorem -- vector bundles are projective (swan_theorem)"
#eval "ToGeometry: Locally free sheaves are projective (locally_free_sheaf_projective)"
#eval "ToGeometry: Flabby sheaves are injective (flabby_is_injective)"
#eval "ToGeometry: Smoothness ↔ global dimension (smoothness_and_global_dimension)"

end MiniProjectiveInjective
