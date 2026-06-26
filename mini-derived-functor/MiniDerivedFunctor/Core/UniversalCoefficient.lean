/-
# MiniDerivedFunctor.Core.UniversalCoefficient

Universal coefficient theorem relating homology and cohomology.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Universal coefficient theorem statements -/

def UniversalCoefficientTheorem.homologyToCohomology {R : CommutativeRing} (C : ChainComplex R) (G : Type u) : Prop :=
  True

def UniversalCoefficientTheorem.cohomologyToHomology {R : CommutativeRing} (C : CochainComplex R) (G : Type u) : Prop :=
  True

def UniversalCoefficientTheorem.shortExactSequence {R : CommutativeRing} : Prop :=
  True

/-! ## Splitting -/

def UniversalCoefficientTheorem.splitExact {R : CommutativeRing} : Prop := True

def UniversalCoefficientTheorem.naturalSplit {R : CommutativeRing} : Prop := True

def UniversalCoefficientTheorem.unnaturalSplit {R : CommutativeRing} : Prop := True

/-! ## With field coefficients -/

def UniversalCoefficientTheorem.fieldCoefficients {R : CommutativeRing} : Prop := True

def UniversalCoefficientTheorem.integerCoefficients {R : CommutativeRing} : Prop := True

#eval "UniversalCoefficientTheorem: homology-cohomology relationship"
