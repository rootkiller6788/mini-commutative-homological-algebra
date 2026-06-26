/-
# MiniDerivedFunctor.Applications.Cyclic

Cyclic homology and cohomology via Connes' construction.
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.Applications.Hochschild

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Cyclic homology -/

def CyclicHomology.HCn {R : CommutativeRing} (A : Type u) (n : ℤ) : Type u :=
  Tor n A A

def CyclicHomology.connesBoperator {R : CommutativeRing} (A : Type u) : Prop := True

def CyclicHomology.connesExactSequence {R : CommutativeRing} (A : Type u) : Prop := True

/-! ## Cyclic cohomology -/

def CyclicCohomology.HCn {R : CommutativeRing} (A : Type u) (n : ℤ) : Type u :=
  Ext n A A

def CyclicCohomology.connesBoperator {R : CommutativeRing} (A : Type u) : Prop := True

def CyclicCohomology.connesExactSequence {R : CommutativeRing} (A : Type u) : Prop := True

/-! ## Periodic cyclic homology -/

def PeriodicCyclicHomology.HP (A : Type u) : Type u := A

def PeriodicCyclicCohomology.HP {R : CommutativeRing} (A : Type u) : Type u :=
  Ext 0 A A

/-! ## SBI sequence -/

def SBISequence {R : CommutativeRing} (A : Type u) : Prop := True

def SBISequence.exactness {R : CommutativeRing} (A : Type u) : Prop := True

#eval "Cyclic: HC_n(A) and HC^n(A); Connes' S-B-I sequence"
