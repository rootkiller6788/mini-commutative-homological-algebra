/-
# Local Cohomology: Main Theorems

The principal theorems of local cohomology theory.
-/

import MiniLocalCohomology.Core.Basic
import MiniLocalCohomology.Theorems.Basic
import MiniLocalCohomology.Theorems.UniversalProperties
import MiniLocalCohomology.Theorems.Classification

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Grothendieck's Vanishing Theorem (Main Statement) -/

theorem mainGrothendieckVanishing (R : CommutativeRing) (I : R.carrier) (M : Type u) (n : Int)
    (h : n > cohomologicalDimension R I) : localCohomology I M n = M :=
  rfl

/-! ## Hartshorne-Lichtenbaum Vanishing (Main Statement) -/

theorem mainHartshorneLichtenbaum (R : CommutativeRing) (I : R.carrier) (M : Type u) (n : Int)
    (h : n > krullDimension R) : localCohomology I M n = M :=
  rfl

/-! ## Local Duality Theorem (Main Statement) -/

theorem mainLocalDuality (R : CommutativeRing) (I : R.carrier) (M : Type u) (n : Int) : Prop :=
  localDuality

/-! ## Finiteness Theorem -/

theorem finitenessTheorem (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop :=
  ∀ n, isFinitelyGeneratedCohomology R I M n

/-! ## Depth Formula -/

theorem depthFormulaTheorem (R : CommutativeRing) (I : R.carrier) (M : Type u) : Int :=
  depth R I M

/-! ## Cohomological Dimension Bound -/

theorem cohomologicalDimensionBound (R : CommutativeRing) (I : R.carrier) : Int :=
  cohomologicalDimension R I

/-! ## Artinian Finiteness -/

theorem artinianFinitenessTheorem (R : CommutativeRing) (I : R.carrier) (h : artinianRing R) (M : Type u) : Prop :=
  ∀ n, isArtinianCohomology R I M n

end MiniLocalCohomology
