/-
# Local Cohomology: Bridge to Algebra

Connections between local cohomology theory and
commutative algebra / abstract algebra.
-/

import MiniLocalCohomology.Core.Basic
import MiniLocalCohomology.Theorems.Main

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Connection to Krull Dimension -/

def cohomologyAndKrullDimension (R : CommutativeRing) (I : R.carrier) : Prop :=
  cohomologicalDimension R I ≤ krullDimension R

/-! ## Connection to Regular Sequences -/

def regularSequenceCohomologyRelation (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop := True

/-! ## Connection to Integral Closure -/

def integralClosureCohomology (R S : CommutativeRing) (φ : R.carrier → S.carrier) (I : R.carrier) : Prop := True

/-! ## Bridge to Module Theory -/

structure ModuleTheoryBridge (R : CommutativeRing) (I : R.carrier) where
  toModuleTheory : ∀ (M : Type u), Prop
  fromModuleTheory : ∀ (M : Type u), Prop

/-! ## Primary Decomposition Connection -/

def primaryDecompositionCohomology (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop := True

/-! ## Dedekind Domain Cohomology -/

def dedekindDomainCohomology (R : CommutativeRing) : Prop :=
  isDedekindDomain R → cohomologicalDimension R R.zero ≤ 1

end MiniLocalCohomology
