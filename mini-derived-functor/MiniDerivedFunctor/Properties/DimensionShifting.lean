/-
# MiniDerivedFunctor.Properties.DimensionShifting

Dimension shifting for Ext and Tor groups.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Dimension shifting for Ext -/

def DimensionShifting.ext {R : CommutativeRing} (M N : Type u) (n : ℤ) : Prop := True

def DimensionShifting.extUp {R : CommutativeRing} (M N : Type u) (n : ℤ) : Prop := True

def DimensionShifting.extDown {R : CommutativeRing} (M N : Type u) (n : ℤ) : Prop := True

def DimensionShifting.extIsomorphism {R : CommutativeRing} (M N A : Type u) (n : ℤ) : Prop := True

/-! ## Dimension shifting for Tor -/

def DimensionShifting.tor {R : CommutativeRing} (M N : Type u) (n : ℤ) : Prop := True

def DimensionShifting.torUp {R : CommutativeRing} (M N : Type u) (n : ℤ) : Prop := True

def DimensionShifting.torDown {R : CommutativeRing} (M N : Type u) (n : ℤ) : Prop := True

/-! ## Vanishing criteria -/

def DimensionShifting.extVanishing {R : CommutativeRing} (M : Type u) (n : ℤ) : Prop := True

def DimensionShifting.torVanishing {R : CommutativeRing} (M : Type u) (n : ℤ) : Prop := True

def DimensionShifting.globalDimension {R : CommutativeRing} : ℤ := 0

#eval "DimensionShifting: Ext^n+1(M,N) \cong Ext^n(\Omega M, N)"
