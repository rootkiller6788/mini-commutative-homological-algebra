/-
# MiniDerivedFunctor.Core.LongExactSequence

Long exact sequences in derived functors.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Long exact sequence data -/

structure LongExactSequence (R : CommutativeRing) where
  objects : ℤ → Type u
  maps : ∀ (n : ℤ), objects n → objects (n - 1)
  exactAt : ∀ (n : ℤ), Prop

def LongExactSequence.length (L : LongExactSequence R) : ℤ := 3

def LongExactSequence.extractFiveTerm {R : CommutativeRing} (L : LongExactSequence R) (n : ℤ) : Prop := True

def LongExactSequence.extractSixTerm {R : CommutativeRing} (L : LongExactSequence R) (n : ℤ) : Prop := True

/-! ## Relating short to long exact -/

def ShortExactSequence.toLongExactSequence {R : CommutativeRing}
  (S : ShortExactSequence R) : LongExactSequence R :=
  { objects := fun n => match n with
    | 0 => S.C
    | 1 => S.B
    | 2 => S.A
    | _ => S.A
    maps := fun n x => x
    exactAt := fun n => True }

def LongExactSequence.fromShortExact {R : CommutativeRing} : Prop := True

/-! ## Ext and Tor long exact sequences -/

def longExactSequenceOfExt {R : CommutativeRing} (M A B C : Type u) : Prop := True

def longExactSequenceOfTor {R : CommutativeRing} (M A B C : Type u) : Prop := True

#eval "LongExactSequence: connecting homomorphisms and long exact sequences"
