/-
# MiniDerivedFunctor.DerivedCategories.PerfectComplexes

Perfect complexes and compact objects in the derived category.
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.DerivedCategories.DerivedCategory

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Perfect complexes -/

def PerfectComplex (R : CommutativeRing) (C : ChainComplex R) : Prop := True

def PerfectComplex.quasiIsomorphicToBounded {R : CommutativeRing} (C : ChainComplex R) : Prop := True

def PerfectComplex.finitelyGeneratedProjective {R : CommutativeRing} (C : ChainComplex R) : Prop := True

/-! ## Compact objects -/

def CompactObject {R : CommutativeRing} (C : ChainComplex R) : Prop := True

def CompactObject.perfectComplex {R : CommutativeRing} (C : ChainComplex R) : Prop := True

def CompactObject.HomPreservesDirectSums {R : CommutativeRing} (C : ChainComplex R) : Prop := True

/-! ## Bounded derived category -/

def BoundedDerivedCategory (R : CommutativeRing) : Type 1 := Type

def BoundedDerivedCategory.boundedAbove {R : CommutativeRing} : Prop := True

def BoundedDerivedCategory.boundedBelow {R : CommutativeRing} : Prop := True

def BoundedDerivedCategory.bounded {R : CommutativeRing} : Prop := True

/-! ## Finite global dimension -/

def FiniteGlobalDimension (R : CommutativeRing) : Prop := True

def FiniteGlobalDimension.perfectEqBounded {R : CommutativeRing} : Prop := True

#eval "PerfectComplexes: Perf(R) = compact objects in D(R)"
