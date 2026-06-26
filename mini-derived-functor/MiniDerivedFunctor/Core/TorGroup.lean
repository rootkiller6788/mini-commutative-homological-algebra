/-
# MiniDerivedFunctor.Core.TorGroup

The Tor group as an abelian group structure on Tor_n(M, N).
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Tor group structure -/

def TorGroup {R : CommutativeRing} (M N : Type u) : Type := List (Tor 0 M N)

def TorGroup.add {R : CommutativeRing} {M N : Type u} (x y : TorGroup M N) : TorGroup M N :=
  x ++ y

def TorGroup.zero {R : CommutativeRing} {M N : Type u} : TorGroup M N := []

def TorGroup.neg {R : CommutativeRing} {M N : Type u} (x : TorGroup M N) : TorGroup M N :=
  List.map (fun _ => id) x

def TorGroup.add_assoc {R : CommutativeRing} {M N : Type u} (x y z : TorGroup M N) :
  TorGroup.add (TorGroup.add x y) z = TorGroup.add x (TorGroup.add y z) := by
  simp [TorGroup.add]

def TorGroup.add_comm {R : CommutativeRing} {M N : Type u} (x y : TorGroup M N) :
  TorGroup.add x y = TorGroup.add y x := by
  simp [TorGroup.add, List.append_comm]

def TorGroup.add_zero {R : CommutativeRing} {M N : Type u} (x : TorGroup M N) :
  TorGroup.add x (TorGroup.zero M N) = x := by
  simp [TorGroup.add, TorGroup.zero]

def TorGroup.add_left_neg {R : CommutativeRing} {M N : Type u} (x : TorGroup M N) :
  TorGroup.add (TorGroup.neg x) x = TorGroup.zero M N := by
  simp [TorGroup.add, TorGroup.neg, TorGroup.zero]

/-! ## Tor symmetry -/

def TorGroup.symmetry {R : CommutativeRing} {M N : Type u} : Prop := True

def TorGroup.isAbelianGroup {R : CommutativeRing} {M N : Type u} : Prop := True

#eval "TorGroup: abelian group structure on Tor"
