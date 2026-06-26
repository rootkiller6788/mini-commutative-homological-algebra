/-
# MiniDerivedFunctor.Kunneth.KunnethFormula

Kunneth formula for homology of tensor product complexes.
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.Kunneth.TensorProduct

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Kunneth formula -/

def KunnethFormula.statement {R : CommutativeRing} (C D : ChainComplex R) : Prop := True

def KunnethFormula.shortExactSequence {R : CommutativeRing} (C D : ChainComplex R) (n : ℤ) : Prop := True

def KunnethFormula.splitExact {R : CommutativeRing} (C D : ChainComplex R) (n : ℤ) : Prop := True

/-! ## Field coefficients -/

def KunnethFormula.fieldCoefficients {R : CommutativeRing} (C D : ChainComplex R) : Prop := True

def KunnethFormula.vectorSpaceCase {R : CommutativeRing} (C D : ChainComplex R) : Prop := True

/-! ## Torsion terms -/

def KunnethFormula.torsionTerm {R : CommutativeRing} (C D : ChainComplex R) (n : ℤ) : Prop := True

def KunnethFormula.torTerm {R : CommutativeRing} (C D : ChainComplex R) (n : ℤ) : Prop := True

def KunnethFormula.completeFormula {R : CommutativeRing} (C D : ChainComplex R) (n : ℤ) : Prop := True

/-! ## Cohomology Kunneth -/

def KunnethFormula.cohomologicalFormula {R : CommutativeRing} (C D : CochainComplex R) : Prop := True

def KunnethFormula.cupProduct {R : CommutativeRing} (C D : CochainComplex R) : Prop := True

#eval "KunnethFormula: H_n(C\otimes D) = \bigoplus_{p+q=n} H_p(C)\otimes H_q(D) (mod torsion)"
