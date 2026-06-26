/-
# Local Cohomology: Standard Examples

Standard examples of local cohomology computations:
regular rings, Gorenstein rings, Cohen-Macaulay modules,
polynomial rings, and power series rings.
-/

import MiniLocalCohomology.Core.Basic
import MiniLocalCohomology.Core.Objects
import MiniLocalCohomology.Properties.Invariants

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Regular Local Ring -/

def regularRingExample (R : CommutativeRing) : Prop := isRegular R

def regularRingCohomology (R : CommutativeRing) (I : R.carrier) (M : Type u) (n : Int) : Type u :=
  localCohomology I M n

/-! ## Gorenstein Ring -/

def gorensteinRingExample (R : CommutativeRing) : Prop := isGorenstein R

/-! ## Cohen-Macaulay Module -/

def cohenMacaulayExample (R : CommutativeRing) (M : Type u) : Prop := isCohenMacaulay R M

/-! ## Polynomial Ring over a Field -/

def polynomialRingCohomology (k : CommutativeRing) (n : Nat) (I : k.carrier) (n' : Int) : Type u :=
  localCohomology I (k.carrier) n'

/-! ## Power Series Ring -/

def powerSeriesCohomology (k : CommutativeRing) (n : Nat) (I : k.carrier) (n' : Int) : Type u :=
  localCohomology I (k.carrier) n'

/-! ## DVR Example -/

def dvrLocalCohomology (R : DVR) (I : R.carrier) (M : Type u) (n : Int) : Type u :=
  localCohomology I M n

/-! ## Zero-Dimensional Ring -/

def zeroDimensionalExample (R : CommutativeRing) (h : artinianRing R) : Prop :=
  cohomologicalDimension R R.zero = 0

/-! ## Complete Intersection Example -/

def completeIntersectionExample (R : CommutativeRing) (I : R.carrier) : Prop := True

end MiniLocalCohomology
