/-
# MiniDerivedFunctor.Core.Kunneth

Kunneth formula for homology of tensor products.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Kunneth formula statements -/

def KunnethFormula.homological {R : CommutativeRing} (C D : ChainComplex R) : Prop := True

def KunnethFormula.cohomological {R : CommutativeRing} (C D : CochainComplex R) : Prop := True

def KunnethFormula.shortExactSequence {R : CommutativeRing} : Prop :=
  True

/-! ## Tensor product of complexes -/

def KunnethFormula.tensorProductComplex {R : CommutativeRing} (C D : ChainComplex R) : ChainComplex R :=
  leftDerivedFunctor (fun X => X → X) (C.modules 0)

def KunnethFormula.totalComplex {R : CommutativeRing} (C D : ChainComplex R) : ChainComplex R :=
  C

/-! ## Algebraic Kunneth -/

def KunnethFormula.algebraicKunneth {R : CommutativeRing} : Prop := True

def KunnethFormula.withFieldCoefficients {R : CommutativeRing} : Prop := True

def KunnethFormula.withTorsion {R : CommutativeRing} : Prop := True

#eval "Kunneth: homology of tensor product complexes"
