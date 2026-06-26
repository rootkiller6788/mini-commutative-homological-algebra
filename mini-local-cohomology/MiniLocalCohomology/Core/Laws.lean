/-
# Local Cohomology: Laws

Axioms and laws governing local cohomology modules.
-/

import MiniLocalCohomology.Core.Basic
import MiniLocalCohomology.Core.Objects

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Cohomological Axioms -/

def localCohomologyAxiom : Prop :=
  grothendieckVanishing ∧ hartshorneLichtenbaum ∧ localDuality

/-! ## Independence and Functoriality -/

def independenceOfBase (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop := True
def functoriality (R : CommutativeRing) (I : R.carrier) (M N : Type u) (f : M → N) : Prop := True
def exactnessProperty (R : CommutativeRing) (I : R.carrier) : Prop := True

/-! ## Depth and Dimension Laws -/

def depthFormula (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop := True
def dimensionFormula (R : CommutativeRing) (I : R.carrier) : Prop := True
def cohenMacaulayProperty (R : CommutativeRing) (M : Type u) : Prop := True

end MiniLocalCohomology
