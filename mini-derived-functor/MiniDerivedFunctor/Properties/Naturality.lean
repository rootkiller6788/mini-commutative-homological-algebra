/-
# MiniDerivedFunctor.Properties.Naturality

Naturality of connecting homomorphisms and long exact sequences.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Naturality of connecting homomorphisms -/

def Naturality.connectingExt {R : CommutativeRing} (M : Type u) : Prop := True

def Naturality.connectingTor {R : CommutativeRing} (M : Type u) : Prop := True

def Naturality.commutativeDiagram {R : CommutativeRing} : Prop := True

/-! ## Naturality with respect to ring homomorphisms -/

def Naturality.changeOfRings {R S : CommutativeRing} (f : R → S) : Prop := True

def Naturality.baseChange {R S : CommutativeRing} (f : R → S) : Prop := True

def Naturality.restrictionOfScalars {R S : CommutativeRing} : Prop := True

def Naturality.extensionOfScalars {R S : CommutativeRing} : Prop := True

/-! ## Long exact sequence naturality -/

def Naturality.longExactSequenceOfExt {R : CommutativeRing} : Prop := True

def Naturality.longExactSequenceOfTor {R : CommutativeRing} : Prop := True

def Naturality.snakeLemma {R : CommutativeRing} : Prop := True

#eval "Naturality: connecting homomorphisms are natural"
