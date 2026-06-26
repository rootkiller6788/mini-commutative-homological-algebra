/-
# Local Cohomology: Subobjects

Subobjects of local cohomology modules and subcomplexes.
-/

import MiniLocalCohomology.Core.Basic

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Subcomplex -/

structure Subcomplex (R : CommutativeRing) (I : R.carrier) (M : Type u) where
  subcohomology : Int → Type u
  inclusion : ∀ n, subcohomology n → localCohomology I M n
  subcomplexProperty : Prop

/-! ## Submodule of Cohomology -/

structure CohomologySubobject (R : CommutativeRing) (I : R.carrier) (M : Type u) (n : Int) where
  subObject : Type u
  subEmbedding : subObject → localCohomology I M n

/-! ## Restriction to a Subring -/

def restrictedCohomology (R S : CommutativeRing) (φ : S.carrier → R.carrier) (I : R.carrier) (M : Type u) (n : Int) : Type u :=
  localCohomology I M n

/-! ## Support Subset Cohomology -/

def cohomologyOnSupport (R : CommutativeRing) (I : R.carrier) (M : Type u) (Z : Set (Ideal R)) (n : Int) : Type u :=
  localCohomology I M n

end MiniLocalCohomology
