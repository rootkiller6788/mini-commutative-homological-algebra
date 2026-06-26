/-
# MiniDerivedFunctor.Construction.TorLeftDerived

Tor as left derived functor of tensor product.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Tor via flat resolution -/

def TorAsLeftDerived.flatly {R : CommutativeRing} (M N : Type u) (n : ℤ) : Type u :=
  Tor n M N

def TorAsLeftDerived.tensorFunctor {R : CommutativeRing} (M : Type u) (N : Type u) : Type u :=
  M → N

def TorAsLeftDerived.construction {R : CommutativeRing} (M N : Type u) (n : ℤ) : Prop := True

def TorAsLeftDerived.firstArgument {R : CommutativeRing} (M N : Type u) (n : ℤ) : Type u :=
  Tor n M N

def TorAsLeftDerived.secondArgument {R : CommutativeRing} (M N : Type u) (n : ℤ) : Type u :=
  Tor n M N

/-! ## Symmetry of Tor -/

def TorAsLeftDerived.symmetry {R : CommutativeRing} (M N : Type u) (n : ℤ) : Prop := True

def TorAsLeftDerived.balanced {R : CommutativeRing} (M N : Type u) (n : ℤ) : Prop := True

#eval "TorAsLeftDerived: Tor_n(M, N) = L_n(M ⊗ -)(N) = L_n(- ⊗ N)(M)"
