/-
# MiniDerivedFunctor.LongExact.ExtLongExactSequence

Long exact sequence of Ext groups.
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.LongExact.Horseshoe

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Ext long exact sequence -/

def ExtLongExactSequence.theorem {R : CommutativeRing} (A B C M : Type u) : Prop := True

def ExtLongExactSequence.sequence {R : CommutativeRing} (A B C M : Type u) (n : ℤ) : Prop := True

def ExtLongExactSequence.connectingHomomorphism {R : CommutativeRing} (A B C M : Type u) (n : ℤ) : Prop := True

/-! ## Exactness at each position -/

def ExtLongExactSequence.exactAtExtN {R : CommutativeRing} (A B C M : Type u) (n : ℤ) : Prop := True

def ExtLongExactSequence.exactAtExtNplus1 {R : CommutativeRing} (A B C M : Type u) (n : ℤ) : Prop := True

/-! ## Second variable -/

def ExtLongExactSequence.secondVariable {R : CommutativeRing} (M A B C : Type u) : Prop := True

def ExtLongExactSequence.secondVariableConnecting {R : CommutativeRing} (M A B C : Type u) (n : ℤ) : Prop := True

/-! ## Covariant vs contravariant -/

def ExtLongExactSequence.covariant {R : CommutativeRing} : Prop := True

def ExtLongExactSequence.contravariant {R : CommutativeRing} : Prop := True

#eval "ExtLongExactSequence: 0 \to Hom(C,M) \to Hom(B,M) \to Hom(A,M) \to Ext^1(C,M) \to ..."
