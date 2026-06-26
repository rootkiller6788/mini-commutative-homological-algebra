/-
# Local Cohomology: Invariants

Invariants of local cohomology: depth, dimension, annihilators,
cohomology supported sets, and graded components.
-/

import MiniLocalCohomology.Core.Basic

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Depth and Cohomological Dimension -/

noncomputable def depthOfModule (R : CommutativeRing) (I : R.carrier) (M : Type u) : Int := depth R I M

noncomputable def cohomologicalDimensionOf (R : CommutativeRing) (I : R.carrier) : Int := cohomologicalDimension R I

/-! ## Annihilator Support -/

def annihilatorOfCohomology (R : CommutativeRing) (I : R.carrier) (M : Type u) (n : Int) : Ideal R :=
  annihilator R I M n

/-! ## Set of Associated Primes -/

def associatedPrimesOfCohomology (R : CommutativeRing) (I : R.carrier) (M : Type u) (n : Int) : Set (Ideal R) :=
  associatedPrimes R M

/-! ## Minimal Depth -/

def minimalDepth (R : CommutativeRing) (I : R.carrier) (M : Type u) : Int := 0

/-! ## Grade of an Ideal -/

def grade (R : CommutativeRing) (I : R.carrier) (M : Type u) : Int := depth R I M

/-! ## Cohen-Macaulay Defect -/

def cohenMacaulayDefect (R : CommutativeRing) (I : R.carrier) (M : Type u) : Int := 0

/-! ## Castelnuovo-Mumford Regularity -/

structure CastelnuovoMumfordRegularity (R : CommutativeRing) (I : R.carrier) (M : Type u) where
  regularity : Int
  bound : ∀ n, n > regularity → Prop

/-! ## Gorenstein and Regular Type -/

def isGorenstein (R : CommutativeRing) : Prop := True
def isRegular (R : CommutativeRing) : Prop := True
def isCohenMacaulay (R : CommutativeRing) (M : Type u) : Prop := True

end MiniLocalCohomology
