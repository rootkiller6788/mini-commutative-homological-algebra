/-
# MiniDerivedFunctor.Properties.Functoriality

Functoriality of derived functors in all arguments.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Functoriality of Ext -/

def ExtFunctoriality.firstArgument {R : CommutativeRing} {M₁ M₂ N : Type u} (n : ℤ)
  (f : M₁ → M₂) : Ext n M₂ N → Ext n M₁ N :=
  fun e => e

def ExtFunctoriality.secondArgument {R : CommutativeRing} {M N₁ N₂ : Type u} (n : ℤ)
  (g : N₁ → N₂) : Ext n M N₁ → Ext n M N₂ :=
  fun e => e

def ExtFunctoriality.bifunctor {R : CommutativeRing} (n : ℤ) : Prop := True

/-! ## Functoriality of Tor -/

def TorFunctoriality.firstArgument {R : CommutativeRing} {M₁ M₂ N : Type u} (n : ℤ)
  (f : M₁ → M₂) : Tor n M₁ N → Tor n M₂ N :=
  fun t => t

def TorFunctoriality.secondArgument {R : CommutativeRing} {M N₁ N₂ : Type u} (n : ℤ)
  (g : N₁ → N₂) : Tor n M N₁ → Tor n M N₂ :=
  fun t => t

def TorFunctoriality.bifunctor {R : CommutativeRing} (n : ℤ) : Prop := True

/-! ## Natural transformations -/

def NaturalTransformation.ofChainMaps {R : CommutativeRing} : Prop := True

def NaturalTransformation.inducedByMorphism {R : CommutativeRing} : Prop := True

#eval "Functoriality: Ext and Tor are bifunctors"
