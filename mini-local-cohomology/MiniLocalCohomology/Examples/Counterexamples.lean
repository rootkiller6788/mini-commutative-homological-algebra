/-
# Local Cohomology: Counterexamples

Counterexamples in local cohomology:
non-vanishing cohomology, non-Cohen-Macaulay rings,
and pathological behaviors.
-/

import MiniLocalCohomology.Core.Basic
import MiniLocalCohomology.Properties.Invariants

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Non-Cohen-Macaulay Ring -/

def nonCohenMacaulayExample (R : CommutativeRing) : Prop := ¬ isCohenMacaulay R R.carrier

/-! ## Cohomology Not Finitely Generated -/

def cohomologyNotFinitelyGenerated (R : CommutativeRing) (I : R.carrier) (M : Type u) (n : Int) : Prop :=
  ¬ isFinitelyGeneratedCohomology R I M n

/-! ## Counterexample to Hartshorne's Connectedness -/

def hartshorneConnectednessCounterexample (R : CommutativeRing) (I : R.carrier) : Prop :=
  ¬ faltingsConnectednessTheorem R I

/-! ## Non-Independence Example -/

def nonIndependenceExample (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop :=
  ¬ independenceOfBase R I M

/-! ## Infinite Cohomological Dimension -/

def infiniteCohomologicalDimension (R : CommutativeRing) (I : R.carrier) : Prop :=
  cohomologicalDimension R I > 100

/-! ## Torsion but Not I-torsion -/

def torsionNotItorsion (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop :=
  isTorsion R M ∧ ¬ isITorsion R I M

/-! ## Depth Not Realized as Cohomology Zero -/

def depthNotRealizedExample (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop :=
  localCohomology I M (depth R I M) = M

end MiniLocalCohomology
