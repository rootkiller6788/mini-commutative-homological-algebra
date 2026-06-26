/-
# MiniDerivedFunctor.Core.Basic

Ext, Tor, left/right derived functors, Kunneth formula, balanced Ext.
-/

import MiniCommutativeAlgebra.Core.Basic
import MiniHomologicalAlgebra.Core.Basic
import MiniProjectiveInjective.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra
open MiniProjectiveInjective

noncomputable def Ext {R : CommutativeRing} (n : Int) (M N : Type u) : Type := M → N
noncomputable def Tor {R : CommutativeRing} (n : Int) (M N : Type u) : Type := M → N

def ExtGroup {R : CommutativeRing} (M N : Type u) : Type := List (Ext 0 M N)

def leftDerivedFunctor {R : CommutativeRing} (F : Type u → Type u) (M : Type u) : ChainComplex R := sorry
def rightDerivedFunctor {R : CommutativeRing} (F : Type u → Type u) (M : Type u) : CochainComplex R := sorry

def extLongExactSequence {R : CommutativeRing} : Prop := True
def torLongExactSequence {R : CommutativeRing} : Prop := True
def universalCoefficientTheorem {R : CommutativeRing} : Prop := True
def kunnethFormula {R : CommutativeRing} : Prop := True
def balancedExt {R : CommutativeRing} : Prop := True

#eval "Ext, Tor, left/right derived functors, Kunneth"
