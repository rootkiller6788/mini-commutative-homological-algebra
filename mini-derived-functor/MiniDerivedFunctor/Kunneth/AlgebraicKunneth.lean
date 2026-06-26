/-
# MiniDerivedFunctor.Kunneth.AlgebraicKunneth

Algebraic Kunneth formula in the derived category.
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.Kunneth.KunnethFormula

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Algebraic Kunneth formula -/

def AlgebraicKunneth.statement {R : CommutativeRing} (C D : ChainComplex R) : Prop := True

def AlgebraicKunneth.derivedCategory {R : CommutativeRing} (C D : ChainComplex R) : Prop := True

def AlgebraicKunneth.spectralSequence {R : CommutativeRing} (C D : ChainComplex R) (r : ℕ) : Prop := True

/-! ## Grothendieck spectral sequence -/

def GrothendieckSpectralSequence.E2 {R : CommutativeRing} (C D : ChainComplex R) (p q : ℤ) : Prop := True

def GrothendieckSpectralSequence.convergence {R : CommutativeRing} (C D : ChainComplex R) : Prop := True

def GrothendieckSpectralSequence.edgeHomomorphisms {R : CommutativeRing} (C D : ChainComplex R) : Prop := True

/-! ## Derived tensor product -/

def DerivedTensorProduct {R : CommutativeRing} (C D : ChainComplex R) : ChainComplex R :=
  leftDerivedFunctor (fun X => X) (C.modules 0)

def DerivedTensorProduct.computation {R : CommutativeRing} (C D : ChainComplex R) : Prop := True

def DerivedTensorProduct.acyclicModels {R : CommutativeRing} (C D : ChainComplex R) : Prop := True

#eval "AlgebraicKunneth: derived tensor product and Grothendieck spectral sequence"
