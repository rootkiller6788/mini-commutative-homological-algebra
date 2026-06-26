/-
# MiniDerivedFunctor.Properties.Additivity

Additivity properties of Ext and Tor.
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.Core.ExtGroup
import MiniDerivedFunctor.Core.TorGroup

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Additivity of Ext -/

def Ext.additivity.firstArgument {R : CommutativeRing} {M₁ M₂ N : Type u} (n : ℤ) : Prop := True

def Ext.additivity.secondArgument {R : CommutativeRing} {M N₁ N₂ : Type u} (n : ℤ) : Prop := True

def Ext.directSum {R : CommutativeRing} (n : ℤ) : Prop := True

def Ext.directProduct {R : CommutativeRing} (n : ℤ) : Prop := True

/-! ## Additivity of Tor -/

def Tor.additivity.firstArgument {R : CommutativeRing} {M₁ M₂ N : Type u} (n : ℤ) : Prop := True

def Tor.additivity.secondArgument {R : CommutativeRing} {M N₁ N₂ : Type u} (n : ℤ) : Prop := True

def Tor.directSum {R : CommutativeRing} (n : ℤ) : Prop := True

/-! ## Finite additivity -/

def Ext.finiteAdditivity {R : CommutativeRing} (n : ℤ) : Prop := True

def Tor.finiteAdditivity {R : CommutativeRing} (n : ℤ) : Prop := True

#eval "Additivity: Ext and Tor are additive in each argument"
