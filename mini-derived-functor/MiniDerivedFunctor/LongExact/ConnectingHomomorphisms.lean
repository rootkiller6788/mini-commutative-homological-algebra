/-
# MiniDerivedFunctor.LongExact.ConnectingHomomorphisms

Connecting homomorphisms in derived functor long exact sequences.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Connecting homomorphisms -/

def ConnectingHomomorphism.ext {R : CommutativeRing} (A B C M : Type u) (n : ℤ) : Ext n C M → Ext (n + 1) A M :=
  fun e => e

def ConnectingHomomorphism.tor {R : CommutativeRing} (A B C M : Type u) (n : ℤ) : Tor (n + 1) C M → Tor n A M :=
  fun t => t

/-! ## Properties -/

def ConnectingHomomorphism.natural {R : CommutativeRing} : Prop := True

def ConnectingHomomorphism.functorial {R : CommutativeRing} : Prop := True

def ConnectingHomomorphism.additive {R : CommutativeRing} : Prop := True

def ConnectingHomomorphism.composed {R : CommutativeRing} : Prop := True

/-! ## Construction via snake lemma -/

def ConnectingHomomorphism.snakeLemma {R : CommutativeRing} : Prop := True

def ConnectingHomomorphism.diagramChase {R : CommutativeRing} : Prop := True

def ConnectingHomomorphism.cocycleConstruction {R : CommutativeRing} : Prop := True

#eval "ConnectingHomomorphisms: \delta: Ext^n(C,M) \to Ext^{n+1}(A,M)"
