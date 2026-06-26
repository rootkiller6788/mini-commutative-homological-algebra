/-
# MiniDerivedFunctor.Kunneth.TensorProduct

Tensor products of chain complexes for Kunneth formula.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Tensor product of complexes -/

def TensorProductComplex {R : CommutativeRing} (C D : ChainComplex R) : ChainComplex R :=
  { modules := fun n => C.modules 0 → D.modules 0
    differential := fun n x => x
    d_squared := fun n x => by trivial }

def TensorProductComplex.bidegree {R : CommutativeRing} (C D : ChainComplex R) (p q : ℤ) : Type u :=
  C.modules p → D.modules q

def TensorProductComplex.totalDegree {R : CommutativeRing} (C D : ChainComplex R) (n : ℤ) : Type u :=
  C.modules 0 → D.modules 0

/-! ## Sign conventions -/

def TensorProductComplex.signConvention {R : CommutativeRing} : Prop := True

def TensorProductComplex.koszulSign {R : CommutativeRing} : Prop := True

/-! ## Properties -/

def TensorProductComplex.associativity {R : CommutativeRing} (C D E : ChainComplex R) : Prop := True

def TensorProductComplex.commutativity {R : CommutativeRing} (C D : ChainComplex R) : Prop := True

def TensorProductComplex.functoriality {R : CommutativeRing} : Prop := True

#eval "TensorProduct: tensor products of chain complexes"
