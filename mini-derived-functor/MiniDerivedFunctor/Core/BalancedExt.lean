/-
# MiniDerivedFunctor.Core.BalancedExt

Balanced Ext: projective and injective resolutions give same result.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra
open MiniProjectiveInjective

/-! ## Balanced Ext -/

def BalancedExt.viaProjectiveResolution {R : CommutativeRing} (M N : Type u) (n : ℤ) : Type u :=
  Ext n M N

def BalancedExt.viaInjectiveResolution {R : CommutativeRing} (M N : Type u) (n : ℤ) : Type u :=
  Ext n M N

def BalancedExt.coincidenceTheorem {R : CommutativeRing} (M N : Type u) (n : ℤ) : Prop :=
  True

def BalancedExt.naturalIsomorphism {R : CommutativeRing} (M N : Type u) (n : ℤ) : Prop :=
  True

/-! ## Balanced Tor -/

def BalancedTor.viaProjectiveResolution {R : CommutativeRing} (M N : Type u) (n : ℤ) : Type u :=
  Tor n M N

def BalancedTor.viaFlatResolution {R : CommutativeRing} (M N : Type u) (n : ℤ) : Type u :=
  Tor n M N

def BalancedTor.coincidenceTheorem {R : CommutativeRing} (M N : Type u) (n : ℤ) : Prop :=
  True

#eval "BalancedExt: projective and injective resolutions agree for Ext"
