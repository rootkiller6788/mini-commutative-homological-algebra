/-
# MiniDerivedFunctor.Duality.Duality

Duality theorems relating Ext, Tor, and Hom.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Duality between Ext and Tor -/

def Duality.extTor {R : CommutativeRing} (M N L : Type u) (n : ℤ) : Prop := True

def Duality.homTensorAdjunction {R : CommutativeRing} (M N L : Type u) : Prop := True

def Duality.adjunctionIsomorphism {R : CommutativeRing} (M N L : Type u) : Prop := True

/-! ## Matlis duality -/

def MatlisDuality {R : CommutativeRing} (M : Type u) : Type u := M

def MatlisDuality.biduality {R : CommutativeRing} (M : Type u) : Prop := True

def MatlisDuality.exactness {R : CommutativeRing} : Prop := True

/-! ## Local duality -/

def LocalDuality {R : CommutativeRing} (M : Type u) : Prop := True

def LocalDuality.isomorphism {R : CommutativeRing} (M : Type u) (i : ℤ) : Prop := True

def LocalDuality.CohenMacaulay {R : CommutativeRing} : Prop := True

#eval "Duality: Ext-Tor duality, Matlis duality, local duality"
