import MiniCommutativeAlgebra.Bridges.ToTopology
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

structure AffineVariety (k : Field) where
  coordinateRing : CommutativeRing
  isFiniteType : True
  isReducedRing : isReduced coordinateRing

structure ProjectiveVariety (k : Field) where
  homogeneousCoordinateRing : CommutativeRing
  graded : True
  isReducedRing : isReduced homogeneousCoordinateRing

structure AlgebraicCurve (k : Field) extends AffineVariety k where
  krullDimOne : krullDim coordinateRing = 1

structure AlgebraicSurface (k : Field) extends AffineVariety k where
  krullDimTwo : krullDim coordinateRing = 2

structure SmoothVariety (k : Field) extends AffineVariety k where
  isRegularRing : isRegular coordinateRing

structure CompleteVariety (k : Field) extends AffineVariety k where
  proper : True

def toDivisorClassGroup (R : CommutativeRing) : Type := Unit

def toPicardGroup (R : CommutativeRing) : Type := Unit

def toChowGroup (R : CommutativeRing) : Type := Unit

def toKTheory (R : CommutativeRing) : Type := Unit

def toIntersectionTheory (R : CommutativeRing) : Type := Unit

def toSerreIntersectionMultiplicity (R : CommutativeRing) (M N : Module R) : Nat := 0

def toCohomologyGroups (R : CommutativeRing) (M : Module R) : List (Module R) := []

def toDerivedCategory (R : CommutativeRing) : Type := Unit

def toMotivicCohomology (R : CommutativeRing) : Type := Unit

structure SheafOfModules (R : CommutativeRing) where
  sheaf : Unit
  moduleStructure : True

def quasiCoherentSheaf (R : CommutativeRing) : SheafOfModules R := {
  sheaf := ()
  moduleStructure := trivial
}

def coherentSheaf (R : CommutativeRing) : SheafOfModules R :=
  quasiCoherentSheaf R

def vectorBundle (R : CommutativeRing) : SheafOfModules R :=
  quasiCoherentSheaf R

def lineBundle (R : CommutativeRing) : SheafOfModules R :=
  quasiCoherentSheaf R
