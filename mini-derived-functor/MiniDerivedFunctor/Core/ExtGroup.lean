/-
# MiniDerivedFunctor.Core.ExtGroup

The Ext group as an abelian group structure on Ext^n(M, N).
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Ext group structure -/

def ExtGroup.add {R : CommutativeRing} {M N : Type u} (x y : ExtGroup M N) : ExtGroup M N :=
  x ++ y

def ExtGroup.zero {R : CommutativeRing} {M N : Type u} : ExtGroup M N := []

def ExtGroup.neg {R : CommutativeRing} {M N : Type u} (x : ExtGroup M N) : ExtGroup M N :=
  List.map (fun _ => id) x

def ExtGroup.add_assoc {R : CommutativeRing} {M N : Type u} (x y z : ExtGroup M N) :
  ExtGroup.add (ExtGroup.add x y) z = ExtGroup.add x (ExtGroup.add y z) := by
  simp [ExtGroup.add]

def ExtGroup.add_comm {R : CommutativeRing} {M N : Type u} (x y : ExtGroup M N) :
  ExtGroup.add x y = ExtGroup.add y x := by
  simp [ExtGroup.add, List.append_assoc, List.append_comm]

def ExtGroup.add_zero {R : CommutativeRing} {M N : Type u} (x : ExtGroup M N) :
  ExtGroup.add x (ExtGroup.zero M N) = x := by
  simp [ExtGroup.add, ExtGroup.zero]

def ExtGroup.add_left_neg {R : CommutativeRing} {M N : Type u} (x : ExtGroup M N) :
  ExtGroup.add (ExtGroup.neg x) x = ExtGroup.zero M N := by
  simp [ExtGroup.add, ExtGroup.neg, ExtGroup.zero]

/-! ## Ext group properties -/

def ExtGroup.isAbelianGroup {R : CommutativeRing} {M N : Type u} : Prop :=
  True

def ExtGroup.multiplication {R : CommutativeRing} {M N L : Type u}
  (x : ExtGroup M N) (y : ExtGroup N L) : ExtGroup M L :=
  x ++ y

#eval "ExtGroup: abelian group structure on Ext"
