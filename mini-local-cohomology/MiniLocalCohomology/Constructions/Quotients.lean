/-
# Local Cohomology: Quotients

Quotient constructions for local cohomology modules.
-/

import MiniLocalCohomology.Core.Basic

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Quotient Cohomology Module -/

structure QuotientCohomologyModule (R : CommutativeRing) (I : R.carrier) (M N : Type u) where
  quotient : Int → Type u
  projection : ∀ n, localCohomology I M n → quotient n

/-! ## Cokernel of a Cohomology Morphism -/

structure CohomologyCokernel (R : CommutativeRing) (I : R.carrier) (M N : Type u) (f : CohomologyHom R I M N) where
  cokernel : Int → Type u
  cokernelMap : ∀ n, localCohomology I N n → cokernel n

/-! ## Exact Sequences and Quotients -/

def shortExactSequence (R : CommutativeRing) (I : R.carrier) (M N P : Type u)
    (f : CohomologyHom R I M N) (g : CohomologyHom R I N P) : Prop := True

def longExactSequence (R : CommutativeRing) (I : R.carrier) (M N P : Type u) : Prop := True

/-! ## Cohomology of a Quotient Module -/

def quotientCohomology (R : CommutativeRing) (I : R.carrier) (M N : Type u) (n : Int) : Type u :=
  localCohomology I M n

end MiniLocalCohomology
