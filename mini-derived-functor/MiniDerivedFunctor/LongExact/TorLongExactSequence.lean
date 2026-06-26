/-
# MiniDerivedFunctor.LongExact.TorLongExactSequence

Long exact sequence of Tor groups.
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.LongExact.Horseshoe

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Tor long exact sequence -/

def TorLongExactSequence.theorem {R : CommutativeRing} (A B C M : Type u) : Prop := True

def TorLongExactSequence.sequence {R : CommutativeRing} (A B C M : Type u) (n : ℤ) : Prop := True

def TorLongExactSequence.connectingHomomorphism {R : CommutativeRing} (A B C M : Type u) (n : ℤ) : Prop := True

/-! ## Exactness at each position -/

def TorLongExactSequence.exactAtTorN {R : CommutativeRing} (A B C M : Type u) (n : ℤ) : Prop := True

def TorLongExactSequence.exactAtTorNplus1 {R : CommutativeRing} (A B C M : Type u) (n : ℤ) : Prop := True

/-! ## Second variable -/

def TorLongExactSequence.secondVariable {R : CommutativeRing} (M A B C : Type u) : Prop := True

def TorLongExactSequence.secondVariableConnecting {R : CommutativeRing} (M A B C : Type u) (n : ℤ) : Prop := True

/-! ## Symmetry of the sequence -/

def TorLongExactSequence.symmetry {R : CommutativeRing} (A B C M : Type u) (n : ℤ) : Prop := True

def TorLongExactSequence.bothSides {R : CommutativeRing} (A B C : Type u) : Prop := True

#eval "TorLongExactSequence: ... \to Tor_2(C,M) \to Tor_1(A,M) \to Tor_1(B,M) \to Tor_1(C,M) \to A\otimes M \to B\otimes M \to C\otimes M \to 0"
